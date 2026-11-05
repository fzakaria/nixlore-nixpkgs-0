From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Thu, 05 Nov 2026 19:20:35 +0000
Message-ID: <580401.rc4484956951@nixpkgs.nixlore.dev>
In-Reply-To: <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev> <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#discussion_r4484956951
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +      latestVersionCommand = ''
> +        curl -fsSL https://example.org/releases.json | jq -er '.[0].tag_name'
> +      '';
> +    };
> +  })
> +  ```
> +*/

I feel like docs like this belong in the actual nixpkgs documentation. Especially as this might be useful for out-of-tree consumers.
