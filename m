From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libgdstk,python3Packages.gdstk}: init at 0.9.61
Date: Mon, 08 Dec 2025 08:16:43 +0000
Message-ID: <468224.rc2597501724@nixpkgs.nixlore.dev>
In-Reply-To: <468224.rc2597458821@nixpkgs.nixlore.dev>
References: <468224@nixpkgs.nixlore.dev> <468224.rc2597458821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468224#discussion_r2597501724
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgdstk/package.nix b/pkgs/by-name/li/libgdstk/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "C++/Python library for creation and manipulation of GDSII and OASIS files";
> +    homepage = "https://github.com/heitzmann/gdstk";
> +    changelog = "https://github.com/heitzmann/gdstk/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = lib.licenses.boost;
> +    maintainers = with lib.maintainers; [ eljamm ];

Sure, but we'd need explicit agreement from @gonsolo for the latter, which can also be a followup PR in case they're interested in maintaining this.
