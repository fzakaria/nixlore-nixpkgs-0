From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/journald: migrate to rfc42-style config
Date: Fri, 06 Mar 2026 04:59:52 +0000
Message-ID: <455499.rc2893827238@nixpkgs.nixlore.dev>
In-Reply-To: <455499.patch.93111d719625@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev> <455499.patch.93111d719625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499#discussion_r2893827238
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -14,87 +13,71 @@ in
> [...]
> -        NixOS defaults to leaving this unset as enabling audit without auditd running leads to spamming /dev/kmesg with random messages
> -        and if you enable auditd then auditd is responsible for turning auditing on.
> -
> -        If you want to have audit logs in journald and do not mind audit logs also ending up in /dev/kmesg you can set this option to true.
> -
> -        If you want to for some ununderstandable reason disable auditing if auditd enabled it then you can set this option to false.
> -        It is of NixOS' opinion that setting this to false is definitely the wrong thing to do - but it's an option.
> +        Options for the the systemd journal service. See {manpage}`journald.conf(5)` man page

```suggestion
        Options for the systemd journal service. See {manpage}`journald.conf(5)` man page
```
