From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Thu, 07 May 2026 12:34:43 +0000
Message-ID: <517588.rc3201430618@nixpkgs.nixlore.dev>
In-Reply-To: <517588.patch.e0a26f0ad6f2@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev> <517588.patch.e0a26f0ad6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#discussion_r3201430618
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-modal-dictionary/default.nix b/pkgs/development/python-modules/plover-modal-dictionary/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.0.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "plover-modal-dictionary";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-qLr5H6ZvPhzG4Wa6dK45iReABO0EvA5+2afp2ctnc1A=";
> +  };

~~No way to build this from source? If not, needs `meta.sourceProvenance` tag.~~

Found https://github.com/Kaoffie/plover_modal_dictionary
