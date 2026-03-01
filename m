From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: restore using ExecCondition
Date: Sun, 01 Mar 2026 13:18:58 +0000
Message-ID: <495272.c3979943751@nixpkgs.nixlore.dev>
In-Reply-To: <495272@nixpkgs.nixlore.dev>
References: <495272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495272#issuecomment-3979943751
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are/were systemd credentials needed here in the first place?

systemd credentials are being used to inject secrets into Nextcloud in the first place, so `override.config.php` loads secret data and expects it to be at the location systemd provides.
