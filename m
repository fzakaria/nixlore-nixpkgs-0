From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zbar: fix and rename from python3Packages.python-zbar
Date: Sat, 08 Aug 2026 18:04:14 +0000
Message-ID: <550350.rc3741267559@nixpkgs.nixlore.dev>
In-Reply-To: <550350@nixpkgs.nixlore.dev>
References: <550350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550350#discussion_r3741267559
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -38,6 +38,8 @@
>  - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
>    Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
>  
> +- `python3Packages.python-zbar` renamed to `python3Packages.zbar` to match metadata expected by setuptools.
> +

I dont think this is significant enough to be noted?
