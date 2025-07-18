From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.omnom: test snapshot workflow
Date: Fri, 18 Jul 2025 08:59:57 +0000
Message-ID: <426121.rc2215481690@nixpkgs.nixlore.dev>
In-Reply-To: <426121.patch.551b9d240740@nixpkgs.nixlore.dev>
References: <426121@nixpkgs.nixlore.dev> <426121.patch.551b9d240740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426121#discussion_r2215481690
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +30,117 @@ in
>              server.address = "0.0.0.0:${toString servicePort}";
>            };
>          };
> +
> +        programs.firefox = {

Actually, can we split the omnom config in the test to a separate file? (see https://github.com/ngi-nix/ngipkgs/pull/1416#issuecomment-3084776271)
