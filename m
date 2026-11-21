From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 18:37:25 +0000
Message-ID: <590890.rc4654328146@nixpkgs.nixlore.dev>
In-Reply-To: <590890.patch.5cdc9d851641@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.patch.5cdc9d851641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654328146
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix

Upstream dockerfile [starts](https://github.com/lklynet/aurral/pull/1947) the process with tini to fix a bug. Should we do the same? I was able to reproduce a zombie leak locally.
