From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/espanso: service requires restart after login
Date: Thu, 20 Nov 2025 23:57:26 +0000
Message-ID: <463578.c3560699606@nixpkgs.nixlore.dev>
In-Reply-To: <463578@nixpkgs.nixlore.dev>
References: <463578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463578#issuecomment-3560699606
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is likely the issue: <https://github.com/swaywm/sway/issues/7862>

So I'm betting home-manager users can use: `wayland.windowManager.sway.systemd.enable`.
