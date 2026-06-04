From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: add more context to enableWrappers description
Date: Thu, 04 Jun 2026 13:16:40 +0000
Message-ID: <527948.rc3356242511@nixpkgs.nixlore.dev>
In-Reply-To: <527948.patch.f59623d1215d@nixpkgs.nixlore.dev>
References: <527948@nixpkgs.nixlore.dev> <527948.patch.f59623d1215d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527948#discussion_r3356242511
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -181,8 +181,23 @@ in
> [...]
> +
> +        A normal interactive NixOS system requires SUID/SGID wrappers (e.g. for
> +        PAM and sudo). Disabling them, thus will lock you out from your system.
> +
> +        Disabling the SUID/SGID binaries is useful for non-interactive systems
> +        (like a firewall appliance) to minimize the attack surface. In the
> +        future, this might become available for interactive systems as well
> +        (e.g. with systemd's [run0](https://www.freedesktop.org/software/systemd/man/latest/run0).

Missing closing `)`:

```suggestion
        (e.g. with systemd's [run0](https://www.freedesktop.org/software/systemd/man/latest/run0)).
```

Also, I'm not the `e.g` is correct - are there any other options for this to work?
