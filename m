From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vintagestory_1.21.6_=E2=86=92_1.22.0-rc.1?=
Date: Sat, 07 Mar 2026 23:00:52 +0000
Message-ID: <497707.c4017594982@nixpkgs.nixlore.dev>
In-Reply-To: <497707@nixpkgs.nixlore.dev>
References: <497707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497707#issuecomment-4017594982
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain the `pre` and `rc` versions here: https://github.com/dtomvan/nur-packages/blob/master/pkgs/vintagestory-beta/package.nix

Run through the NUR with: `NIXPKGS_ALLOW_UNFREE=1 nix run github:nix-community/nur#repos.dtomvan.vintagestory-beta --impure`.

Or non-flake:
```bash
nix-channel --add https://github.com/nix-community/NUR/archive/main.tar.gz nur
nix-channel --update
NIXPKGS_ALLOW_UNFREE=1 nix-env -iA nur.repos.dtomvan.vintagestory-beta
```

I don't think it's a good idea to update the package to unstable versions, as it would be unexpected for most users.
