From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: silently fails to launch, possibly related to audio/pipewire
Date: Wed, 30 Jul 2025 18:06:32 +0000
Message-ID: <428434.c3137351875@nixpkgs.nixlore.dev>
In-Reply-To: <428434@nixpkgs.nixlore.dev>
References: <428434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428434#issuecomment-3137351875
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0, should we revert https://github.com/NixOS/nixpkgs/commit/5fbda4f2fc2e23b3d65d569f0499b1fb437dac47? It appears that `QT_PLUGIN_PATH` was load bearing for non-NixOS users.
