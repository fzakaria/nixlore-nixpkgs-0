From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: 2.9.6 -> 2.11.0
Date: Sat, 02 May 2026 12:01:32 +0000
Message-ID: <515363.c4363735331@nixpkgs.nixlore.dev>
In-Reply-To: <515363@nixpkgs.nixlore.dev>
References: <515363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515363#issuecomment-4363735331
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [fixed](https://github.com/NixOS/nixpkgs/compare/fe44bba00ae546188446a7dabf00f8ff9ce8f385..ebb711af78478cb6538ec3828865ab7c8e2412c1) the failure of  `cargo-tauri_1`, since we don't want `postPatch` to be set there. 
- `chiri` failure seems to be unrelated and due to sandboxing
- `en-croissant` *same here*
- `modrinth-app{,-unwrapped}` *same here*
- `pawn-appetit` [already fails](https://hydra.nixos.org/job/nixpkgs/unstable/pawn-appetit.aarch64-darwin) on darwin
- `sftool-gui` is fixed in #513679.
