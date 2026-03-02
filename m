From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] boost 1.89 update build failures
Date: Mon, 02 Mar 2026 09:35:26 +0000
Message-ID: <485826.c3983209476@nixpkgs.nixlore.dev>
In-Reply-To: <485826@nixpkgs.nixlore.dev>
References: <485826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485826#issuecomment-3983209476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rusty-tendrils: `krita` seems just fine:
https://hydra.nixos.org/job/nixpkgs/unstable/krita.x86_64-linux

Or more precisely, [a dependency](https://hydra.nixos.org/build/322337844) was affected but it [got fixed](https://github.com/NixOS/nixpkgs/pull/494158#event-23085671886) days ago.
