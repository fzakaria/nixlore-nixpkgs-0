From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/journald: migrate to rfc42-style config
Date: Sat, 27 Jun 2026 13:26:16 +0000
Message-ID: <455499.c4817880902@nixpkgs.nixlore.dev>
In-Reply-To: <455499@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499#issuecomment-4817880902
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a status on this? I'd love this to get merged so we could implement [journal namespaces](https://man.archlinux.org/man/systemd-journald.service.8#JOURNAL_NAMESPACES) trivially. That would turn `services.journald.namespaces` into `attrsOf settingsModule` :)
