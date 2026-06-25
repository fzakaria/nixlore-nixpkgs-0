From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Thu, 25 Jun 2026 14:55:53 +0000
Message-ID: <533429.rc3475373193@nixpkgs.nixlore.dev>
In-Reply-To: <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev> <533429.patch.4a9210e1ec3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#discussion_r3475373193
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nspawn-daemon-reexec-dbus.nix b/nixos/tests/nspawn-daemon-reexec-dbus.nix
> @@ -0,0 +1,83 @@
> [...]
> +      # iterations; 40 keeps the test bounded while reliably surfacing it.
> +      REEXECS = 40
> +
> +
> +      def bus_broken():
> +          """One bounded read-only bus call. A broken bus prints a transport
> +          error or hangs until `timeout` kills it (status 124). Both count as
> +          broken. Merge stderr to get the error string."""

> Merge the stderr to get the error string

Don't comment the what, but hte why only please.
