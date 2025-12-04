From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernel updates for 2025-12-01
Date: Thu, 04 Dec 2025 10:59:02 +0000
Message-ID: <466782.rc2588563748@nixpkgs.nixlore.dev>
In-Reply-To: <466782.rc2588548453@nixpkgs.nixlore.dev>
References: <466782@nixpkgs.nixlore.dev> <466782.rc2588548453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466782#discussion_r2588563748
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -795,7 +804,7 @@ in
>    packageAliases = {
>      linux_default = packages.linux_6_12;

Ok, will that also get backported to 25.11 eventually?
