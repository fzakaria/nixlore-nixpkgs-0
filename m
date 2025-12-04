From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernel updates for 2025-12-01
Date: Thu, 04 Dec 2025 10:56:58 +0000
Message-ID: <466782.rc2588555193@nixpkgs.nixlore.dev>
In-Reply-To: <466782.rc2588548453@nixpkgs.nixlore.dev>
References: <466782@nixpkgs.nixlore.dev> <466782.rc2588548453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466782#discussion_r2588555193
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -795,7 +804,7 @@ in
>    packageAliases = {
>      linux_default = packages.linux_6_12;

Technically yes, but most of the out of tree modules aren't compatible yet, so we'll update the default once that situation improves.
