From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attest: init at 0.5.4
Date: Sun, 28 Jun 2026 22:12:29 +0000
Message-ID: <514299.rc3488614704@nixpkgs.nixlore.dev>
In-Reply-To: <514299.patch.591a1ddaebb1@nixpkgs.nixlore.dev>
References: <514299@nixpkgs.nixlore.dev> <514299.patch.591a1ddaebb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514299#discussion_r3488614704
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attest/package.nix b/pkgs/by-name/at/attest/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "attest";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-JqVfkBXdazpwTWJuVUb6Jd8azxv8ol5op8vHg2wTfqk=";
> +  };
> +
> +  cargoHash = "sha256-kFbYbga95OLTuAfdmu0Jm7380ib1mXSqPwC3GaJVnq4=";
> +
> +  doInstallCheck = true;

```suggestion
```

This is the default, unless I'm forgetting something?
