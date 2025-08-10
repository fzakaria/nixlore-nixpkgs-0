From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdenticon-cli: init at 3.3.0
Date: Sun, 10 Aug 2025 22:33:28 +0000
Message-ID: <432643.rc2265470111@nixpkgs.nixlore.dev>
In-Reply-To: <432643.patch.c221fb1b3742@nixpkgs.nixlore.dev>
References: <432643@nixpkgs.nixlore.dev> <432643.patch.c221fb1b3742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432643#discussion_r2265470111
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdenticon-cli/package.nix b/pkgs/by-name/jd/jdenticon-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +in
> +buildNpmPackage {
> +  pname = "jdenticon-cli";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "dmester";
> +    repo = "jdenticon";
> +    rev = version;

```suggestion
    tag = version;
```
