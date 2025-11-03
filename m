From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Mon, 03 Nov 2025 02:27:36 +0000
Message-ID: <452315.rc2485183239@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2485183239
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/fonts.toml b/pkgs/by-name/mo/monaspace/fonts.toml
> @@ -0,0 +1,38 @@
> +version = "1.301"
> +baseUrl = "https://github.com/githubnext/monaspace/releases/download"
> +fontFamily = "monaspace"
> +
> +[[fonts]]
> +hash = "sha256-H6J4InGyXabZuslywuzNYqw14zymzF90JKxa7CikOIM="

This is the hash that I get when I try to build it.  Please verify.
```suggestion
hash = "sha256-/A5/zipWaaSpTGUBVZOE0EihJY9tu0JAH+6+gyHbDxo="
```
