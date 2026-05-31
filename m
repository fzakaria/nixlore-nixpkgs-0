From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure environment from display-manager.service is propagated
Date: Sun, 31 May 2026 20:51:02 +0000
Message-ID: <523948.c4588052316@nixpkgs.nixlore.dev>
In-Reply-To: <523948@nixpkgs.nixlore.dev>
References: <523948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523948#issuecomment-4588052316
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see gdm makes it to `start-hyprland` but I don't see a reason for it crashing (maybe the mentioned `debug:disable_logs = false` would add more context?)

I haven't tried hyprland locally yet, I'll let you know if I can reproduce it.
