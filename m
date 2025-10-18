From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Sat, 18 Oct 2025 09:07:15 +0000
Message-ID: <450065.rc2441871505@nixpkgs.nixlore.dev>
In-Reply-To: <450065.rc2441798674@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev> <450065.rc2441798674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#discussion_r2441871505
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
> @@ -8,7 +8,6 @@
>    pkg-config,
>    gtk3,
>    libsoup_2_4,
> -  webkitgtk_4_0,

I am removing it when it's in the last position because otherwise, formatter will handle it weirdly.
