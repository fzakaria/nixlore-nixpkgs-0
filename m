From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hmcl: fail to launch old minecraft versions with openjdk8
Date: Fri, 09 Jan 2026 03:18:18 +0000
Message-ID: <478262.c3726869208@nixpkgs.nixlore.dev>
In-Reply-To: <478262@nixpkgs.nixlore.dev>
References: <478262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478262#issuecomment-3726869208
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

successfully reproduced with

```
nix-shell \
  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-25.11.tar.gz \
  -p hmcl openjdk8 \
  --pure \
  --keep DISPLAY \
  --keep WAYLAND_DISPLAY \
  --keep XAUTHORITY \
  --keep XDG_RUNTIME_DIR \
  --keep DBUS_SESSION_BUS_ADDRESS \
  --run "hmcl"
```

fixing...
