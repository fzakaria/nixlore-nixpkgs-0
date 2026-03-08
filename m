From: "sound-chimera" <sound-chimera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sun, 08 Mar 2026 19:14:13 +0000
Message-ID: <486412.c4019812565@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-4019812565
X-GitHub-Login: sound-chimera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also experienced problems with small fonts and an unusable glitchy interface, it's probably because of [this](https://wails.io/docs/guides/nixos-font/), and adding `wrapGAppsHook3` to `nativeBuildInputs` fixed it for me locally.
