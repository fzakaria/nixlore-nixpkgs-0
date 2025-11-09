From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopamine: respect NIXOS_OZONE_WL
Date: Sun, 09 Nov 2025 10:20:17 +0000
Message-ID: <460013.c3507903603@nixpkgs.nixlore.dev>
In-Reply-To: <460013@nixpkgs.nixlore.dev>
References: <460013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460013#issuecomment-3507903603
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dopamine uses Electron 26 which needs the `--ozone-platform-hint=auto` flag for wayland support.
From my testing, wayland seemed to work better overall but @Guanran928 you should still test to see if there's any major bugs.
