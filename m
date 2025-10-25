From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 05:22:52 +0000
Message-ID: <452315.rc2462576399@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462576399
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/fonts.toml b/pkgs/by-name/mo/monaspace/fonts.toml
> @@ -0,0 +1,26 @@
> +version = "1.301"
> +baseUrl = "https://github.com/githubnext/monaspace/releases/download"
> +

See [this comment](https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462605517) for reasoning.
```suggestion
fontFamily = "monaspace"
```
