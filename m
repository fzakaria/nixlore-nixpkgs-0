From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: keep nspawn notify socket drained after boot
Date: Mon, 22 Jun 2026 11:54:40 +0000
Message-ID: <533429.c4767967430@nixpkgs.nixlore.dev>
In-Reply-To: <533429@nixpkgs.nixlore.dev>
References: <533429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533429#issuecomment-4767967430
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix looks correct to me.  If you are not runnig systemd-nspawn inside a unit and disabling transient unit spawning too then you are indeed responsible for draining the notification socket continuously.
