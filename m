From: "gauthsvenkat" <gauthsvenkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-card.nix: `systemd.services.expand-root-partition.script` might fail
Date: Fri, 28 Aug 2026 21:02:03 +0000
Message-ID: <554294.c5457720325@nixpkgs.nixlore.dev>
In-Reply-To: <554294@nixpkgs.nixlore.dev>
References: <554294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554294#issuecomment-5457720325
X-GitHub-Login: gauthsvenkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same on Raspberry Pi 400 and Raspberry Pi 5, sd-image-aarch64 built from 2c423e03bbaf: first boot fails with `sfdisk: failed to parse partition number: '--no-reread'`.
