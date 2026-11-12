From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 06:12:14 +0000
Message-ID: <586342.rc4546946469@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542354022@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542354022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4546946469
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -1,30 +1,40 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit (finalAttrs) pname version;
> -    hash = "sha256-+txG1MQWbZaVq322p4ZctzanPw+geEf9ilu5kGQI3Qk=";
> +  src = fetchFromGitHub {
> +    owner = finalAttrs.pname;
> +    repo = finalAttrs.pname;
> +    rev = "veusz-${finalAttrs.version}";

+
