From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: init at 0.1.6
Date: Mon, 01 Sep 2025 22:29:52 +0000
Message-ID: <436754.rc2314619162@nixpkgs.nixlore.dev>
In-Reply-To: <436754.patch.00bb68554ede@nixpkgs.nixlore.dev>
References: <436754@nixpkgs.nixlore.dev> <436754.patch.00bb68554ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436754#discussion_r2314619162
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "prek";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "j178";
> +    repo = "prek";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
