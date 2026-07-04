From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: add header feature to nrd to inject a custom headers
Date: Sat, 04 Jul 2026 10:15:06 +0000
Message-ID: <535662.rc3522977673@nixpkgs.nixlore.dev>
In-Reply-To: <535662.patch.7c1a8c45bfdc@nixpkgs.nixlore.dev>
References: <535662@nixpkgs.nixlore.dev> <535662.patch.7c1a8c45bfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535662#discussion_r3522977673
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/header.html b/doc/doc-support/header.html
> @@ -0,0 +1,7 @@
> +
> +    <nav class="manual-header--tabs">
> +        Nixpkgs <#>
> +        NixOS <https://nixos.org/manual/nixos/stable/>

Currently those links are static and always point to the stable channel of the nixos / nixpkgs manual. If you uses the version picker on one of the manuals to go to unstable, I would expect going to the unstable channel of the other manual using this link instead of the stable version.
