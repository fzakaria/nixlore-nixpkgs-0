From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Mon, 01 Jun 2026 16:09:16 +0000
Message-ID: <526756.rc3335542222@nixpkgs.nixlore.dev>
In-Reply-To: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r3335542222
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/package.nix b/pkgs/by-name/cu/cups-kyodialog/package.nix
> @@ -24,7 +24,7 @@
>  assert region == "Global" || region == "EU";
>  
>  let
> -  kyodialog_version = "9.4";
> +  kyodialog_version = "10.0";
>    date = "20240521";

Not changing the date is not a typo.
The download links still use the same date, just the content has changed.
Interestingly the downloaded file _is_ called KyoceraLinuxPackages-20260223.tar.gz, but trying to download that instead of the old date return a 404.
