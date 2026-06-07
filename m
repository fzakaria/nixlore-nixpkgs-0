From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kazumi: 2.1.1 -> 2.1.3
Date: Sun, 07 Jun 2026 15:03:30 +0000
Message-ID: <524672.rc3369569963@nixpkgs.nixlore.dev>
In-Reply-To: <524672.patch.fac5eb98a503@nixpkgs.nixlore.dev>
References: <524672@nixpkgs.nixlore.dev> <524672.patch.fac5eb98a503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524672#discussion_r3369569963
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
> @@ -98,6 +98,12 @@ flutter338.buildFlutterApplication {
>      webkitgtk_4_1
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace \
> +      lib/pages/plugin_editor/plugin_view_page.dart \
> +      --replace-fail "onReorderItem:" "onReorder:"
> +  '';

please document what this fixes/why it is needed. are there any relevant upstream issues/prs?
