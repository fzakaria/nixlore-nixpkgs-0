From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 26 Sep 2026 17:24:41 +0000
Message-ID: <556271.rc4112141716@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r4112141716
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -389,7 +391,34 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
> [...]
> +      --chdir $out/share/foo \
> +      --add-flag "--config.store-dir=/tmp/pnpm-store" \
> +      --add-flag "--config.verify-deps-before-run=false" \
> +      --add-flag run \
> +      --add-flag start
> +  '';
> +}
> +```

I'm wondering how this is related to this PR 🤔 

I feel like at least it should be a separate commit.
