From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: Update uwsm bin path
Date: Thu, 25 Dec 2025 17:36:13 +0000
Message-ID: <471349.c3691627734@nixpkgs.nixlore.dev>
In-Reply-To: <471349@nixpkgs.nixlore.dev>
References: <471349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471349#issuecomment-3691627734
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not? All that it does is `uwsm start -e -D Hyprland hyprland.desktop`, which itself contains `start-hyprland` currently. In the [linked PR](https://github.com/hyprwm/Hyprland/pull/12718) I'm installing the full bin path to avoid PATH problems in NixOS.
