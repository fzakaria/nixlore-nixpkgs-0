From: "dstathis" <dstathis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_joplin-desktop_3.6.16_=E2=86=92_3.7.0+?=
Date: Tue, 15 Sep 2026 06:22:30 +0000
Message-ID: <561351.c5675714696@nixpkgs.nixlore.dev>
In-Reply-To: <561351@nixpkgs.nixlore.dev>
References: <561351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561351#issuecomment-5675714696
X-GitHub-Login: dstathis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the PR is almost merged. In the mean time, if you need a workaround:

```
nix-shell -p appimage-run --run "appimage-run ~/Downloads/Joplin-3.7.18.AppImage"
```

(appimage can be found on the joplin github release page)
