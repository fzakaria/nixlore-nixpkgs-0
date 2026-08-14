From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: 13.2.1 -> 14.5.0
Date: Fri, 14 Aug 2026 15:01:49 +0000
Message-ID: <524641.rc3784870510@nixpkgs.nixlore.dev>
In-Reply-To: <524641.rc3784667049@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev> <524641.rc3784667049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641#discussion_r3784870510
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
> @@ -37,11 +39,11 @@
> [...]
>    pname = "harfbuzz${lib.optionalString withIcu "-icu"}";
> -  version = "13.2.1";
> +  version = "14.3.1";
>  
>    src = fetchurl {
>      url = "https://github.com/harfbuzz/harfbuzz/releases/download/${finalAttrs.version}/harfbuzz-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-ZpXaPrfhvgqjCS/k2BQzoztH9FGSWcdZ1ynjqaVcFCk=";
> +    hash = lib.fakeHash;

Artifact of updating the worktree for 14.3.1, resolved now. Thank you for the ping though. I forgot to force push again.
