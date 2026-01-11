From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 04:31:10 +0000
Message-ID: <475836.rc2679221239@nixpkgs.nixlore.dev>
In-Reply-To: <475836.r3647406711@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.r3647406711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679221239
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1327,7 +1327,7 @@ in
>    rabbitmq = runTest ./rabbitmq.nix;
>    radarr = runTest ./radarr.nix;
>    radicale = runTest ./radicale.nix;
> -  radicle = runTest ./radicle.nix;
> +  radicle = handleTest ./radicle.nix { };

FYI `handleTest` is deprecated (according to its definition's comment in `nixos/tests/all-tests.nix`) in favor of `runTest`.
