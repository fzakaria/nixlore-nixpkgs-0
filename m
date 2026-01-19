From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 19 Jan 2026 07:53:51 +0000
Message-ID: <478109.rc2703634570@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2701251081@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2701251081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2703634570
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1579,6 +1579,7 @@ in
>    teleports = runTest ./teleports.nix;
>    temporal = runTest ./temporal.nix;
>    terminal-emulators = handleTest ./terminal-emulators.nix { };
> +  test-containers = runTest ./test-containers.nix;

Very sensible, thank you!
