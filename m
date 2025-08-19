From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 19 Aug 2025 14:07:09 +0000
Message-ID: <427944.rc2285393718@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2284833236@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2284833236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2285393718
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocdbgapi/default.nix b/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
> @@ -12,7 +12,7 @@
>    texliveSmall,
>    doxygen,
>    graphviz,
> -  buildDocs ? true,
> +  buildDocs ? false, # TODO: revert to true, docs build fixed in PR pending merge

#423435

Has been merged so need to drop this change.
