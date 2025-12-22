From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Mon, 22 Dec 2025 11:25:19 +0000
Message-ID: <471903.c3681655634@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3681655634
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setup Nextcloud, wait some days, observe the config file be GC'ed.

As discussed before, this is not a way to reproduce this.

Bottom-line, share your full config, please.

> I wonder if we could change systemd-tmpfiles to write the content of the config instead of symlinking to a file in the store.

Honestly, my biggest regret about Nextcloud is that I didn't reject the patch to use a different data-dir. This has caused so much avoidable support effort over the years. Should've told everyone to bind-mount their stuff into `/var/lib/nextcloud` (that's what I do for instance).
