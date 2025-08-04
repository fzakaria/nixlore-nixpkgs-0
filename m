From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 04 Aug 2025 17:28:43 +0000
Message-ID: <428972.c3151754786@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3151754786
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check `lib.filter ({ value, ... }: value ? display-manager) options.systemd.services.definitionsWithLocations`.
