From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Fri, 07 Nov 2025 00:25:42 +0000
Message-ID: <457950.rc2501291790@nixpkgs.nixlore.dev>
In-Reply-To: <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.patch.2ff05e71b2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r2501291790
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headson/package.nix b/pkgs/by-name/he/headson/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      Structure‑aware `heal`/tail` for JSON and YAML.  Get a compact
> +      preview that shows both the shape and representative values of
> +      your data, all within a strict byte budget.  (Just like
> +      `head`/`tail`, `headson` can also work with unstructured text
> +      files.)
> +    '';
> +    homepage = "https://github.com/kantord/headson";
> +    changelog = "https://github.com/kantord/headson/blob/${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/kantord/headson/blob/v${finalAttrs.version}/CHANGELOG.md";
```

with overrides, `src.tag` is not guaranteed to be defined
