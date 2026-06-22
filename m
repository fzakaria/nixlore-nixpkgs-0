From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Mon, 22 Jun 2026 13:31:04 +0000
Message-ID: <533429.rc3452581780@nixpkgs.nixlore.dev>
In-Reply-To: <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3452581780
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-daemon-reexec-dbus.nix b/nixos/tests/nspawn-daemon-reexec-dbus.nix
> @@ -0,0 +1,119 @@
> [...]
> +              check_return=False,
> +              timeout=45,
> +          )
> +          broken, status, out = bus_broken()
> +          machine.log(f"[reexec {i}] status={status} out={out.strip()!r}")
> +          if broken:
> +              broke_at = i
> +              break

I like how these lines read like poetry.
