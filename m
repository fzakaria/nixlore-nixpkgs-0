From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Load root profile in nspawn tests
Date: Mon, 22 Jun 2026 16:46:11 +0000
Message-ID: <534299.rc3453966936@nixpkgs.nixlore.dev>
In-Reply-To: <534299.rc3453884819@nixpkgs.nixlore.dev>
References: <534299@nixpkgs.nixlore.dev> <534299.rc3453884819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534299#discussion_r3453966936
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/container-root-profile.nix b/nixos/tests/container-root-profile.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("multi-user.target")
> +    noprofile.wait_for_unit("multi-user.target")
> +    machine.succeed("hello")
> +    machine.execute("sleep 3600")

'Twas all in jest, good sir.

`sleep` has been removed.
