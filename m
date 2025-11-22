From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaimgui: init at 0.10.0.2
Date: Sat, 22 Nov 2025 15:53:48 +0000
Message-ID: <464016.rc2553208818@nixpkgs.nixlore.dev>
In-Reply-To: <464016.patch.c2e057c630e0@nixpkgs.nixlore.dev>
References: <464016@nixpkgs.nixlore.dev> <464016.patch.c2e057c630e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464016#discussion_r2553208818
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaimgui/package.nix b/pkgs/by-name/re/reaimgui/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/UserPlugins
> +    install -Dm755 reaper_imgui-x86_64.so $out/UserPlugins
> +
> +    mkdir -p $out/Data
> +    cp reaper_imgui_doc.html $out/Data

Is this a standard path for such plugins?
