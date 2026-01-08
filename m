From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betteralign: init at 0.8.3
Date: Thu, 08 Jan 2026 14:48:38 +0000
Message-ID: <469257.rc2672655170@nixpkgs.nixlore.dev>
In-Reply-To: <469257.patch.43d995beccc9@nixpkgs.nixlore.dev>
References: <469257@nixpkgs.nixlore.dev> <469257.patch.43d995beccc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469257#discussion_r2672655170
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betteralign/package.nix b/pkgs/by-name/be/betteralign/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      betteralign is a tool to detect structs that would use less
> +      memory if their fields were sorted and optionally sort such fields.
> +    '';
> +    homepage = "https://github.com/dkorunic/betteralign";
> +    changelog = "https://github.com/dkorunic/betteralign/releases/tag/v${version}";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "betteralign";
> +    broken = stdenv.hostPlatform.isAarch64;

```suggestion
    # https://github.com/dkorunic/betteralign/issues/26
    broken = stdenv.hostPlatform.isAarch64;
```

Don't hide the details
