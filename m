From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-gateway: change default of user and system option to false
Date: Sun, 02 Nov 2025 18:33:46 +0000
Message-ID: <457795.rc2484946298@nixpkgs.nixlore.dev>
In-Reply-To: <457795@nixpkgs.nixlore.dev>
References: <457795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457795#discussion_r2484946298
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -139,6 +139,8 @@
>  
>  - `services.forgejo.dump.age` now defaults to `4w`, which deletes dumps older than 4 weeks. This new behaviour could result in older backups being deleted.
>  
> +- `services.journald.gateway.user` and `services.journald.gateway.system` now defaults to `false`. This new behaviour matches the default behaviour of the [`systemd-journal-gatewayd`](https://www.freedesktop.org/software/systemd/man/latest/systemd-journal-gatewayd.service.html) service itself.
> +

This needs to be in the NixOS manual in `nixos/doc/manual/release-notes/rl-2511.section.md`, not the Nixpkgs manual in `doc/release-notes/rl-2511.section.md`
