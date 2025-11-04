From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Tue, 04 Nov 2025 09:06:15 +0000
Message-ID: <456882.c3484745217@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3484745217
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.0.54 is now released. Note only the AppImage link below returns 403 (access denied).

We don't know if the AppImage link will ever be working, Cursor haven't provided any meaningful response. I think break aarch64-linux for now, pending either:
1. The next update (which seem to be quite frequent), maybe the link will be working then
2. A refactored derivation that uses the .deb files

```bash
curl -s https://api2.cursor.sh/updates/api/download/stable/linux-arm64/cursor | jq
```

{
  "downloadUrl": "https://downloads.cursor.com/production/7a31bffd467aa2d9adfda69076eb924e9062cb27/linux/arm64/Cursor-2.0.54-aarch64.AppImage",
  "rehUrl": "https://cursor.blob.core.windows.net/remote-releases/7a31bffd467aa2d9adfda69076eb924e9062cb20/vscode-reh-linux-arm64.tar.gz",
  "debUrl": "https://downloads.cursor.com/production/7a31bffd467aa2d9adfda69076eb924e9062cb27/linux/arm64/deb/arm64/deb/cursor_2.0.54_arm64.deb",
  "rpmUrl": "https://downloads.cursor.com/production/7a31bffd467aa2d9adfda69076eb924e9062cb27/linux/arm64/rpm/aarch64/cursor-2.0.54.el8.aarch64.rpm",
  "version": "2.0.54",
  "commitSha": "7a31bffd467aa2d9adfda69076eb924e9062cb27"
}
