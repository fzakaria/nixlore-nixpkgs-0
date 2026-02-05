From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_22
Date: Thu, 05 Feb 2026 12:18:40 +0000
Message-ID: <487193.c3853296774@nixpkgs.nixlore.dev>
In-Reply-To: <487193@nixpkgs.nixlore.dev>
References: <487193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487193#issuecomment-3853296774
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

Dependency of `tmux-fingers` onto "faulty" llvm22-rc2 got introduced via https://github.com/NixOS/nixpkgs/pull/484749. [Locally reverting](https://github.com/obreitwi/dot_nixos/commit/89ec847cec7042dbea5997ae9000841110fe4590) worked as a workaround for the build failure, keeping `tmux-fingers` usable.
