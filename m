From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix socket `sshd-vsock`
Date: Sat, 11 Apr 2026 22:11:57 +0000
Message-ID: <509055.rc3068662076@nixpkgs.nixlore.dev>
In-Reply-To: <509055.patch.c6e01cc83887@nixpkgs.nixlore.dev>
References: <509055@nixpkgs.nixlore.dev> <509055.patch.c6e01cc83887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509055#discussion_r3068662076
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -886,6 +886,21 @@ in
>        serviceConfig.ExecSearchPath = "${config.services.openssh.package}/bin";
>        overrideStrategy = "asDropin";
>      };
> +
> +    # re-implementation of systemd generated sshd-vsock.socket with fix path

```suggestion
    # Fix paths in sshd-vsock.socket
```
