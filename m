From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 04:39:06 +0000
Message-ID: <557896.rc3900820216@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3900820216
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-system/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/apple/swift-system";
> +    description = "Low-level APIs and types for Swift";
> +    license = lib.licenses.asl20;
> +    teams = [ lib.teams.swift ];

Should it list platforms? (Should all packages under the set get the same platforms derived from the base swift platform list, somehow?)
