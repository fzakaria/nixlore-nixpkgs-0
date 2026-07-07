From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.16.6 -> 1.18.0
Date: Tue, 07 Jul 2026 16:53:08 +0000
Message-ID: <529532.c4906247776@nixpkgs.nixlore.dev>
In-Reply-To: <529532@nixpkgs.nixlore.dev>
References: <529532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529532#issuecomment-4906247776
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien yes that is fine. It is the basic rendering of icons that seems to cause all apps to crash. so it should work

but for me (using Flatpak 1.18.0) that issue is still not fixed it seems

trying to load an SVG in Loupe:

```
Loader process exited early with status '1'Command:
 env -i XDG_RUNTIME_DIR="/run/user/1002" "flatpak-spawn" "--sandbox" "--watch-bus" "--directory=/" "--forward-fd=37" "prlimit" "--as=4288597196" "/usr/libexec/glycin-loaders/2+/glycin-svg" "--dbus-fd" "37"
```
