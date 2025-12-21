From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.yy0931.vscode-sqlite3-editor: run chmod on binaries to fix extension
Date: Sun, 21 Dec 2025 04:05:38 +0000
Message-ID: <472862.c3678428324@nixpkgs.nixlore.dev>
In-Reply-To: <472862@nixpkgs.nixlore.dev>
References: <472862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472862#issuecomment-3678428324
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls
sqlite3-editor-darwin-arm64
sqlite3-editor-darwin-x64
sqlite3-editor-linux-arm-gnu
sqlite3-editor-linux-arm-musl
sqlite3-editor-linux-arm64-gnu
sqlite3-editor-linux-arm64-musl
sqlite3-editor-linux-x64-gnu
sqlite3-editor-linux-x64-musl
sqlite3-editor-win32-arm64.exe
sqlite3-editor-win32-ia32.exe
sqlite3-editor-win32-x64.exe
```

Perhaps an `arch` parameter should be added to reduce the package size.

Perhaps an `autoPatchelfHook` should be added.
