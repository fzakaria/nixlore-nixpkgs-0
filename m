From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 22:38:12 +0000
Message-ID: <474601.c3695104424@nixpkgs.nixlore.dev>
In-Reply-To: <474601@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#issuecomment-3695104424
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented the changes now.

mpv-unwrapped.wrapper got deprecated, but I can't add it to aliases.nix because of "Alias mpv-wrapper is still in all-packages.nix". I didn't find more packages that use this except of svp.
I'm still not sure about darwin.
