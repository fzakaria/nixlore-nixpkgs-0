From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Thu, 19 Nov 2026 17:25:27 +0000
Message-ID: <573844.rc4632508731@nixpkgs.nixlore.dev>
In-Reply-To: <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev> <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844#discussion_r4632508731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/non-mixer-xt/package.nix b/pkgs/by-name/no/non-mixer-xt/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    # Steinberg VST3 SDK submodules this doesn't (EnableVST3Support is off
> +    # below) -- not worth hand-fetching nonlib/FL separately and splicing
> +    # them in just to dodge that extra download.
> +    fetchSubmodules = true;
> +    hash = "sha256-Snsk0PCwpjU8w0DmNsjOhgZlrFBrmlCLVBS5NC8/oNM=";
> +  };
> +
> +  # nixpkgs' fltk splits cairo support into a separate static lib that

That is not our fault, we are using the upstreams defaults
