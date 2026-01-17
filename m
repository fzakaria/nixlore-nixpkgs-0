From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins: init
Date: Sat, 17 Jan 2026 21:10:16 +0000
Message-ID: <481145.rc2701580294@nixpkgs.nixlore.dev>
In-Reply-To: <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
References: <481145@nixpkgs.nixlore.dev> <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481145#discussion_r2701580294
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre-plugins/generated.json b/pkgs/applications/misc/calibre-plugins/generated.json
> @@ -0,0 +1,2950 @@
> [...]
> +  ]
> + },
> + "ANOBII": {
> +  "version": "0.4.3",
> +  "src": {
> +   "name": "ANOBII.zip",
> +   "url": "https://plugins.calibre-ebook.com/142708.zip",
> +   "hash": "sha256-1oVdEAn/29H9ygPMVyZjvh7P30rv+yFZV932j1DweEM="

No idea how stable those links are, I hope they do not delete old versions, but building an archive (a mirror git repo with all plugins) should be easy
