From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Thu, 05 Nov 2026 21:44:24 +0000
Message-ID: <583190.rc4486435613@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4486022502@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4486022502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4486435613
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +  withAnySceneImporter ? true,
> +  withAssimpImporter ? true,
> +  withAudio ? true,
> +  withGlfwApplication ? true,
> +  withGlxApplication ? true,
> +  withGlxContext ? true,
> +  withObjImporter ? true,
> +  withSDL2Application ? true,

Agreed ;)
