From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcagent: init at 0.1.0
Date: Mon, 22 Sep 2025 03:56:46 +0000
Message-ID: <445102.rc2366663174@nixpkgs.nixlore.dev>
In-Reply-To: <445102.patch.cbd996f1f620@nixpkgs.nixlore.dev>
References: <445102@nixpkgs.nixlore.dev> <445102.patch.cbd996f1f620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445102#discussion_r2366663174
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "lcagent";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "librecast";
> +    repo = "lcagent";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
