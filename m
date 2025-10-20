From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.keyoxide: migrate from nodePackages
Date: Mon, 20 Oct 2025 17:56:00 +0000
Message-ID: <453924.rc2445722043@nixpkgs.nixlore.dev>
In-Reply-To: <453924.patch.9227e50841ab@nixpkgs.nixlore.dev>
References: <453924@nixpkgs.nixlore.dev> <453924.patch.9227e50841ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453924#discussion_r2445722043
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyoxide-cli/package.nix b/pkgs/by-name/ke/keyoxide-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "keyoxide-cli";
> +  version = "0.4.4";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "keyoxide";
> +    repo = "keyoxide-cli";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
