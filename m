From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud{34,35}Packages.apps.memories: init at 11.0.2
Date: Tue, 03 Nov 2026 19:31:38 +0000
Message-ID: <582597.rc4459504043@nixpkgs.nixlore.dev>
In-Reply-To: <582597.rc4456997128@nixpkgs.nixlore.dev>
References: <582597@nixpkgs.nixlore.dev> <582597.rc4456997128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582597#discussion_r4459504043
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -16,13 +16,21 @@ let
> [...]
> +    "34" = latestVersionForNc."35";
> +    "35" = {
> +      version = "11.0.1";
> +      appHash = "sha256-MZRG4C9DCTD7IOk4e5YDlmAAzYTvLp+yck8EVBXwuD8=";
> +      srcHash = "sha256-Bjg+AKf+Q+qyr/LnXLJmTS2Wk609SzOwgxUDLUUFHIY=";
> +      vendorHash = "sha256-rEJXO55TKg3GMV5/5JQsRf0tktzNQovY9ONtDFuznqk=";
>      };
> -    "34" = latestVersionForNc."33";

Did I understand this comment correctly? By defining nc34 and using it for nc35.
