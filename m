From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Fri, 07 Nov 2025 02:49:41 +0000
Message-ID: <457950.rc2501504242@nixpkgs.nixlore.dev>
In-Reply-To: <457950.rc2501291790@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev> <457950.rc2501291790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#discussion_r2501504242
X-GitHub-Login: yzhou216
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

It is true that `src.tag` is an override trap.  However, when one overrides `src.rev`, the expected `changelog` won't be the same anymore, thus should also be overridden.
