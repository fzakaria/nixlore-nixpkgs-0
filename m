From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2025.12.0 -> 2025.12.1
Date: Tue, 27 Jan 2026 03:37:21 +0000
Message-ID: <484274.rc2730103073@nixpkgs.nixlore.dev>
In-Reply-To: <484274.rc2730097693@nixpkgs.nixlore.dev>
References: <484274@nixpkgs.nixlore.dev> <484274.rc2730097693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484274#discussion_r2730103073
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/dont-use-platform-triple.patch b/pkgs/by-name/bi/bitwarden-desktop/dont-use-platform-triple.patch

See https://github.com/NixOS/nixpkgs/pull/369559
Things like this were done before that PR:
```
mv desktop_native/napi/desktop_napi.* desktop_native/napi/desktop_napi.linux-${bitwardenDesktopNativeArch}-musl.node
```
because something something cpu architecture IDK.
It might be that after the napi version bump, the binary names will start to match again, but I'm not sure.
I can check.
