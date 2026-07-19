From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.falcon: refactor
Date: Sun, 19 Jul 2026 20:35:58 +0000
Message-ID: <543185.rc3611310813@nixpkgs.nixlore.dev>
In-Reply-To: <543185.rc3611306885@nixpkgs.nixlore.dev>
References: <543185@nixpkgs.nixlore.dev> <543185.rc3611306885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543185#discussion_r3611310813
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
> @@ -14,6 +14,7 @@
>    cbor2,
>    httpx,
>    msgpack,
> +  msgspec,
>    mujson,
>    orjson,
>    pytest7CheckHook,

Correct. This is the function argument up here and down there it is being referenced.
