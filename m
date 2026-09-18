From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gerbera: 3.0.0 -> 3.2.1
Date: Fri, 18 Sep 2026 11:18:15 +0000
Message-ID: <555878.rc4046227058@nixpkgs.nixlore.dev>
In-Reply-To: <555878.patch.7ea49f1077dc@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev> <555878.patch.7ea49f1077dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878#discussion_r4046227058
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzippp/package.nix b/pkgs/by-name/li/libzippp/package.nix
> @@ -0,0 +1,47 @@
> +{

i could raise many small points but the easiest way would be replacing the whole file with the one in my pr https://github.com/quantenzitrone/nixpkgs/blob/10afa9dcc64f5643e3c9f62e3276093d7d5d020f/pkgs/by-name/li/libzippp/package.nix

In particular it uses `tag` instead of `rev` has `meta.longDescription`, `meta.pkgConfigModules`, `passthru.tests`, patches the correct version string into `CMakeLists.txt` and has (in my opinion) better attribute ordering
