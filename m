From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gs1200-exporter: init at 2.11.12
Date: Thu, 21 May 2026 07:09:23 +0000
Message-ID: <505127.rc3279297973@nixpkgs.nixlore.dev>
In-Reply-To: <505127.patch.cf53c7c9175d@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev> <505127.patch.cf53c7c9175d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127#discussion_r3279297973
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -692,6 +692,7 @@ in
>    guacamole-server = runTest ./guacamole-server.nix;
>    guix = handleTest ./guix { };
>    gvisor = runTest ./gvisor.nix;
> +  gs1200-exporter = handleTest ./gs1200-exporter.nix { };

Please use runTest instead of handleTest, make sure to adjust the test.
Look at any existing test which uses runTest to see how it works.
