From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-astro: init at 0.14.1
Date: Thu, 12 Feb 2026 11:43:08 +0000
Message-ID: <478434.rc2798409515@nixpkgs.nixlore.dev>
In-Reply-To: <478434.patch.03290a276a97@nixpkgs.nixlore.dev>
References: <478434@nixpkgs.nixlore.dev> <478434.patch.03290a276a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478434#discussion_r2798409515
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-astro/package.nix b/pkgs/by-name/pr/prettier-plugin-astro/package.nix

```suggestion
    license = licenses.mit;
    platforms = lib.platforms.unix;
```
or something more appropriate (`lib.platforms.*`). Without `meta.platforms` defined, Hydra won't build and cache the derivation. https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-platforms
