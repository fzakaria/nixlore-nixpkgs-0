From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {xf86-video-{savage,siliconmotion,trident,vmware,voodoo,openchrome},xkeyboard-config_custom}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Sat, 10 Jan 2026 20:17:56 +0000
Message-ID: <478783.c3733462104@nixpkgs.nixlore.dev>
In-Reply-To: <478783@nixpkgs.nixlore.dev>
References: <478783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478783#issuecomment-3733462104
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah i kinda knew nixpkgs-vet wouldn't allow functions in `pkgs/by-name` where do i put xkeyboard-config_custom?

Just somewhere in `all-packages.nix` would do. We currently don't really have a way to correctly deal with functions.
