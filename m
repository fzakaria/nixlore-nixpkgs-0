From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activemq-cpp: init at 3.9.5
Date: Mon, 14 Sep 2026 17:36:44 +0000
Message-ID: <561940.rc4007856721@nixpkgs.nixlore.dev>
In-Reply-To: <561940.rc4004090930@nixpkgs.nixlore.dev>
References: <561940@nixpkgs.nixlore.dev> <561940.rc4004090930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561940#discussion_r4007856721
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/activemq-cpp/package.nix b/pkgs/by-name/ac/activemq-cpp/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "activemq-cpp";
> +  version = "3.9.5";
> +
> +  src = fetchurl {
> +    url = "mirror://apache/activemq/activemq-cpp/${finalAttrs.version}/activemq-cpp-library-${finalAttrs.version}-src.tar.gz";
> +    hash = "sha256-WFgQbyG7VB1aOUeQZzGiGHsA3JGHD6TgKGagPpi+opI=";
> +  };

I assumed using "mirrors" was the preferred way, since activemq package also fetches it from this mirror. However, I agree with this change.
