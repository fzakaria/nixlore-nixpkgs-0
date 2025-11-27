From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ragnarwm: add update script, 1.4 -> 1.5
Date: Thu, 27 Nov 2025 07:49:48 +0000
Message-ID: <465525.rc2567485079@nixpkgs.nixlore.dev>
In-Reply-To: <465525.patch.30bfc0898862@nixpkgs.nixlore.dev>
References: <465525@nixpkgs.nixlore.dev> <465525.patch.30bfc0898862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465525#discussion_r2567485079
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
> @@ -10,17 +10,18 @@
> [...]
> +  version = "1.5";
>  
>    src = fetchFromGitHub {
>      owner = "cococry";
>      repo = "Ragnar";
>      rev = finalAttrs.version;
> -    hash = "sha256-OZhIwrKEhTfkw9K8nZIwGZzxXBObseWS92Y+85HmdNs=";
> +    hash = "";

typing from mobile, hence no hash
