From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xit: init at 0-unstable-2026-10-03
Date: Mon, 11 May 2026 13:26:24 +0000
Message-ID: <517746.rc3219249136@nixpkgs.nixlore.dev>
In-Reply-To: <517746.patch.66052d15e25d@nixpkgs.nixlore.dev>
References: <517746@nixpkgs.nixlore.dev> <517746.patch.66052d15e25d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517746#discussion_r3219249136
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xit/package.nix b/pkgs/by-name/xi/xit/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      be compatible with Git remotes and workflows while combining
> +      snapshot-based storage with patch-based merging. Bundled TUI.
> +    '';
> +    homepage = "https://github.com/xit-vcs/${finalAttrs.pname}";
> +    changelog = "https://github.com/xit-vcs/${finalAttrs.pname}/commit/${finalAttrs.src.rev}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ philocalyst ];
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "xit";
```
