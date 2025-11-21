From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Fri, 21 Nov 2025 17:08:14 +0000
Message-ID: <442910.rc2550437909@nixpkgs.nixlore.dev>
In-Reply-To: <442910.rc2549784452@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.rc2549784452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2550437909
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dict2css/default.nix b/pkgs/development/python-modules/dict2css/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  build-system = [ whey ];
> +
> +  dependencies = [ cssutils ];
> +
> +  pythonImportsCheck = [ "dict2css" ];
> +
> +  pythonNamespaces = [ "dict2css" ];

No, I just copied what I saw in other python packages. I'll check if they can be removed.
