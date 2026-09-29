From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 29 Sep 2026 22:01:58 +0000
Message-ID: <541612.rc4138796091@nixpkgs.nixlore.dev>
In-Reply-To: <541612.rc4135353375@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev> <541612.rc4135353375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4138796091
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  postPatch = "mv src/NuGet.config NuGet.Config";
> +
> +  installPath = "${placeholder "out"}/lib/${finalAttrs.pname}/bin";

Fixed
