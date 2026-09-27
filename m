From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonotic: add Darwin app bundle support
Date: Sun, 27 Sep 2026 15:51:33 +0000
Message-ID: <521771.rc4115972428@nixpkgs.nixlore.dev>
In-Reply-To: <521771.patch.fea2be0a7f75@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev> <521771.patch.fea2be0a7f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771#discussion_r4115972428
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d0/d0-blind-id/package.nix b/pkgs/by-name/d0/d0-blind-id/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    domain = "gitlab.com";
> +    owner = "xonotic";
> +    repo = "d0_blind_id";
> +    tag = "xonotic-v${finalAttrs.version}";
> +    hash = "sha256-ERiZZ32GMoLt0Fkp0yAhhW91tvXyjFlK3BlLaOl+HtM=";
> +  };
> +
> +  strictDeps = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
