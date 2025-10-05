From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.9.0 -> 0.10.0, add logger as maintainer
Date: Sun, 05 Oct 2025 01:28:59 +0000
Message-ID: <448674.c3368657596@nixpkgs.nixlore.dev>
In-Reply-To: <448674@nixpkgs.nixlore.dev>
References: <448674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448674#issuecomment-3368657596
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: The hyprutils 0.10.0 update breaks ABI compatibility which affects several Hyprland plugins. These are being fixed in separate PRs:

- #448705 - Fix hyprspace compatibility with hyprutils 0.10.0
- #448707 - Fix hyprsplit compatibility with hyprutils 0.10.0
- hyprgrass - Not yet fixed, waiting for upstream compatibility update

These PRs can be merged independently, but all three plugins need to be fixed before hyprutils 0.10.0 can be merged to avoid breaking user configurations.
