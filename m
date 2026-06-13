From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcan: init at v1.1.1
Date: Sat, 13 Jun 2026 12:42:47 +0000
Message-ID: <531350.rc3407967784@nixpkgs.nixlore.dev>
In-Reply-To: <531350.patch.f674066c06f2@nixpkgs.nixlore.dev>
References: <531350@nixpkgs.nixlore.dev> <531350.patch.f674066c06f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531350#discussion_r3407967784
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcan/package.nix b/pkgs/by-name/gc/gcan/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.0.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "applicative-systems";
> +    repo = "gcan";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
tag is prefered over rev
