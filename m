From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusee-nano: fix version scheme
Date: Mon, 20 Jul 2026 13:52:05 +0000
Message-ID: <543810.rc3614782256@nixpkgs.nixlore.dev>
In-Reply-To: <543810.rc3614412344@nixpkgs.nixlore.dev>
References: <543810@nixpkgs.nixlore.dev> <543810.rc3614412344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543810#discussion_r3614782256
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fusee-nano/package.nix b/pkgs/by-name/fu/fusee-nano/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "fusee-nano";
> -  version = "unstable-2023-05-17";
> +  version = "0.5.3-unstable-2023-05-17";

Yes, this is a timezone difference. I don't know if there's a convention for this but it's the 17th in my local timezone, the upstream commit's local timezone, and UTC.
