From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jocalsend: init at 1.6.1803
Date: Wed, 20 Aug 2025 05:31:45 +0000
Message-ID: <435106.rc2287025171@nixpkgs.nixlore.dev>
In-Reply-To: <435106.rc2286711500@nixpkgs.nixlore.dev>
References: <435106@nixpkgs.nixlore.dev> <435106.rc2286711500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435106#discussion_r2287025171
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "jocalsend";
> +  version = "1.6.1803";
> +
> +  src = fetchFromGitea {
> +    domain = "git.kittencollective.com";
> +    owner = "nebkor";
> +    repo = "joecalsend";
> +    rev = finalAttrs.version;

I was using tag first but for some reason it didn't work and I went with rev, now it works.
