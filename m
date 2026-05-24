From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-calc: init at 0-unstable-2025-10-06
Date: Sun, 24 May 2026 14:12:16 +0000
Message-ID: <523599.c4528975784@nixpkgs.nixlore.dev>
In-Reply-To: <523599@nixpkgs.nixlore.dev>
References: <523599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523599#issuecomment-4528975784
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. You should override your nixpkgs with either an overlay or if you use flakes `--override-input nixpkgs /path/to/changed/nixpkgs` on rebuild

Then you can access your new plugin using `pkgs.vimPlugins.blink-calc`
