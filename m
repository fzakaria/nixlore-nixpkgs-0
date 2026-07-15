From: "kenis1108" <kenis1108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: use cargo-tauri.hook for Darwin .app bundle
Date: Wed, 15 Jul 2026 05:50:26 +0000
Message-ID: <541721.c4977322231@nixpkgs.nixlore.dev>
In-Reply-To: <541721@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721#issuecomment-4977322231
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done — updated  `meta.platforms` to `lib.platforms.linux ++ lib.platforms.darwin`  to match upstream (Linux / macOS / Windows only).
