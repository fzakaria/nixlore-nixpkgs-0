From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter324: drop
Date: Mon, 27 Oct 2025 10:35:07 +0000
Message-ID: <456062.rc2465169904@nixpkgs.nixlore.dev>
In-Reply-To: <456062.rc2465078942@nixpkgs.nixlore.dev>
References: <456062@nixpkgs.nixlore.dev> <456062.rc2465078942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456062#discussion_r2465169904
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/git-hashes.json b/pkgs/by-name/en/ente-auth/git-hashes.json
> @@ -1,12 +1,7 @@
>  {
>    "ente_crypto_dart": "sha256-xBBK9BdXh4+OTj+Jkf3zh5sMZjXtvhyuE1R5LFE8iTY=",
> -  "flutter_inappwebview": "sha256-kskXtWxgp7/g1xThm5Wk3Akeaw3DHGN99PARLJyGL3A=",

I've tested removing webkitgtk from the dependencies locally with this PR branch and the build passes (even if it's unrelated, that's a rather big dependency to be able to remove!)
