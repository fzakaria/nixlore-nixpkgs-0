From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [Backport release-25.11] Gnome updates 2026-02-14
Date: Wed, 22 Apr 2026 10:04:09 +0000
Message-ID: <495324.c4295306597@nixpkgs.nixlore.dev>
In-Reply-To: <495324@nixpkgs.nixlore.dev>
References: <495324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495324#issuecomment-4295306597
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while going through my individual opened backports, I came across PR: 
- https://github.com/NixOS/nixpkgs/pull/505006

which I somehow failed to implement in this one here.
Namely, commits (pretty much all except the one for [gnome-control-center: 49.3 → 49.4](https://github.com/NixOS/nixpkgs/pull/484316/changes/fb39dd05d6c973e9f9a4c7ef50c7b00379e76920):
- 808164c10c7308624b2505b791c535542f98c0d5 ([libcloudproviders: 0.3.6 → 0.4.0](https://github.com/NixOS/nixpkgs/pull/484316/changes/808164c10c7308624b2505b791c535542f98c0d5))
- 2e4265618bd6af7c1665b998e009bc9a4ed1b21a ([folks: 0.15.9 → 0.15.12](https://github.com/NixOS/nixpkgs/pull/484316/changes/2e4265618bd6af7c1665b998e009bc9a4ed1b21a))
- 33d49d89185c0cfd2ef7f66f7aae2c86ea5832da ([gnome-mahjongg: 49.0.1 → 49.1.1](https://github.com/NixOS/nixpkgs/pull/484316/changes/33d49d89185c0cfd2ef7f66f7aae2c86ea5832da))
- 0cca0feb094f3019b46c419b2c6d48d67beca233 ([libmsgraph: 0.3.3 → 0.3.4](https://github.com/NixOS/nixpkgs/pull/484316/changes/0cca0feb094f3019b46c419b2c6d48d67beca233))

Sorry for this oversight, I just realized now! Maybe you (@JohnRTitor) can just merge the above mentioned backport PR? Or should it be a new, clean cherry pick of the mentioned commits? If yes, I can create a new PR in an hour or two.
