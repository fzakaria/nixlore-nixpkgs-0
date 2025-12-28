From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 23:54:49 +0000
Message-ID: <474601.r3614872763@nixpkgs.nixlore.dev>
In-Reply-To: <474601@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#pullrequestreview-3614872763
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not surprised about `aliases.nix` :(

i found that defining the alias inside `mpv-unwrapped/package.nix` _does_ work. if you think that's too weird though, i'd settle for `passthru.wrapper = throw "mpv-unwrapped.wrapper has been replaced with mpv.override"`
