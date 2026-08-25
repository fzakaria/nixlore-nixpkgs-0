From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.4.8 -> 3.4.9
Date: Tue, 25 Aug 2026 11:00:54 +0000
Message-ID: <556274.rc3852293859@nixpkgs.nixlore.dev>
In-Reply-To: <556274.rc3852292393@nixpkgs.nixlore.dev>
References: <556274@nixpkgs.nixlore.dev> <556274.rc3852292393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556274#discussion_r3852293859
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtail/package.nix b/pkgs/by-name/mt/mtail/package.nix
> @@ -8,18 +8,18 @@
> [...]
> -  version = "3.4.8";
> +  version = "3.4.9";
>    __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "jaqx0r";
>      repo = "mtail";
>      rev = "v${finalAttrs.version}";

Can you change this aswell? you're touching the package anyway. (non-blocking)
