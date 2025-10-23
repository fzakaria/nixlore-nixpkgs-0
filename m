From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 20:04:41 +0000
Message-ID: <440052.rc2457089143@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2457089143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,224 @@
> [...]
> +          #PrivateMounts = true;
> +
> +          #RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];
> +
> +          # Do not filter control groups and system calls since this needs to run a container runtime
> +          #ProtectControlGroups = true;
> +          #SystemCallArchitectures = "native";
> +          #SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";

```suggestion
          # Do not filter control groups and system calls since this needs to run a container runtime
```
