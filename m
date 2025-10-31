From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.locust: 2.37.14 -> 2.42.1 (incl. upgrades of dependencies)
Date: Fri, 31 Oct 2025 06:59:16 +0000
Message-ID: <457006.rc2480332543@nixpkgs.nixlore.dev>
In-Reply-To: <457006.rc2479671458@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev> <457006.rc2479671458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006#discussion_r2480332543
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
> @@ -21,19 +21,21 @@
>    pytest7CheckHook,
>    simple-websocket,
>    uvicorn,
> +  redis,
> +  valkey,

Many thanks for this suggestion - I have added it.
