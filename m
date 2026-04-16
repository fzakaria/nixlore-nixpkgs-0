From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.21
Date: Thu, 16 Apr 2026 17:40:39 +0000
Message-ID: <510466.rc3095209378@nixpkgs.nixlore.dev>
In-Reply-To: <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
References: <510466@nixpkgs.nixlore.dev> <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510466#discussion_r3095209378
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +          --frozen-lockfile \
> +          --os="*"
> +
> +        # Bun keys packages in node_modules/.bun by resolved-version directories,
> +        # and those selections can vary across platforms. Canonicalize that store
> +        # into a stable package-name view so the vendored node_modules hash tracks
> +        # package contents instead of Bun's platform-dependent layout details.
> +        bun --bun ${./canonicalize-node-modules.ts}

I am still not sure if this is an actual issue or AI hallucinations, since nothing like that is done in https://github.com/NixOS/nixpkgs/pull/376299. But whatever, it wouldn't hurt
