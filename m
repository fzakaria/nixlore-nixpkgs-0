From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.1.0-unstable-2026-09-16
Date: Fri, 23 Oct 2026 12:07:36 +0000
Message-ID: <506626.rc4359334793@nixpkgs.nixlore.dev>
In-Reply-To: <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev> <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626#discussion_r4359334793
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
> @@ -0,0 +1,128 @@
> [...]
> +          Override individual entries to use a custom config file instead.
> +
> +          Set an entry to `null` to stop managing that filename in `/etc/intel_lpmd`,
> +          which allows it to be managed mutably.
> +
> +          `process_cpuset.xml` supplies the default process classification rules.
> +          `process_cpuset_user.xml` is not managed by default, so
> +          `intel_lpmd_control ADD-PROCESS` can create and update it.

`intel_lpmd_control` binary is also configurable, see https://github.com/dmfrpro/intel-lpmd-flake/blob/main/module.nix#L29
