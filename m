From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: migrate from tensorflow to ai-edge-litert
Date: Thu, 15 Jan 2026 02:24:35 +0000
Message-ID: <480163.rc2692735866@nixpkgs.nixlore.dev>
In-Reply-To: <480163.patch.1235bf64d59e@nixpkgs.nixlore.dev>
References: <480163@nixpkgs.nixlore.dev> <480163.patch.1235bf64d59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480163#discussion_r2692735866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ai-edge-litert/update.py b/pkgs/development/python-modules/ai-edge-litert/update.py
> @@ -0,0 +1,87 @@
> [...]
> +    )
> +    releases = metadata["releases"][version]
> +
> +    out = {
> +        "version": version,
> +        "src": defaultdict(dict),
> +    }
> +    for release in releases:

skip non-wheel releases
