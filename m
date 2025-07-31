From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: reintroduce `unset QT_PLUGIN_PATH`
Date: Thu, 31 Jul 2025 20:14:07 +0000
Message-ID: <429903.c3141215941@nixpkgs.nixlore.dev>
In-Reply-To: <429903@nixpkgs.nixlore.dev>
References: <429903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429903#issuecomment-3141215941
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleted any zoom related cache/config and ran
`NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:Yarny0/nixpkgs/zoom-fix-qt#zoom-us`
on both sway and niri
works well! The weird freezing issue with the audio interfaces seems to be gone too, thanks!
