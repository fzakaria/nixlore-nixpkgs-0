From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/usbguard: packages, audit options
Date: Wed, 02 Dec 2026 14:43:49 +0000
Message-ID: <512952.rc4771312854@nixpkgs.nixlore.dev>
In-Reply-To: <512952.patch.547591f764ed@nixpkgs.nixlore.dev>
References: <512952@nixpkgs.nixlore.dev> <512952.patch.547591f764ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512952#discussion_r4771312854
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -167,6 +170,15 @@ in
> [...]
> +      AuditBackend = lib.mkOption {
> +        type = lib.types.enum ["FileAudit" "LinuxAudit"];
> +        default = "FileAudit";
> +        example = "LinuxAudit";
> +        description = ''
> +          USBGuard audit events log backend.
> +        '';
> +      };

Do either of these require additional packages to be installed, or additional settings elsewhere on the system? If so, these should be added below.
