From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cutter
Date: Thu, 22 Oct 2026 22:41:18 +0000
Message-ID: <576576.c6352901321@nixpkgs.nixlore.dev>
In-Reply-To: <576576@nixpkgs.nixlore.dev>
References: <576576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576576#issuecomment-6352901321
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, `iaito` has the same build failure (since `cutter` is a fork of `iaito` as I undestand): https://hydra.nixos.org/build/349674298
This seems to be caused by the update from Qt 6.11 to 6.12.
Upstream cutter issue: https://github.com/rizinorg/cutter/issues/3668
Upstream cutter PR: https://github.com/rizinorg/cutter/pull/3670
