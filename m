From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakaotalk: init at 25.7.3
Date: Thu, 09 Jul 2026 14:30:20 +0000
Message-ID: <436278.rc3552406953@nixpkgs.nixlore.dev>
In-Reply-To: <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
References: <436278@nixpkgs.nixlore.dev> <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436278#discussion_r3552406953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakaotalk/package.nix b/pkgs/by-name/ka/kakaotalk/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kakaotalk";
> +  version = "25.7.3";
> +
> +  src = fetchurl {
> +    url = "https://app-pc.kakaocdn.net/talk/win32/KakaoTalk_Setup.exe";
> +    hash = "sha256-c4ufYpQgc3MCmE9Olbkta0YxE+fvN8RYeUvT0B72VMU=";

This should be using an archived url, otherwise the hash will break soon.
