From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super: init at 0.1.0
Date: Thu, 12 Feb 2026 12:39:07 +0000
Message-ID: <476856.rc2798671888@nixpkgs.nixlore.dev>
In-Reply-To: <476856.r3790786001@nixpkgs.nixlore.dev>
References: <476856@nixpkgs.nixlore.dev> <476856.r3790786001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476856#discussion_r2798671888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/super.nix b/nixos/tests/super.nix
> @@ -0,0 +1,20 @@
> [...]
> +    };
> +  testScript = ''
> +    machine.start()
> +
> +    data = machine.succeed("echo '\"hello, world\"' | super -color=false -f=line -")
> +
> +    assert data == "hello, world\n"
> +  '';

Can this be a test inside the package?
