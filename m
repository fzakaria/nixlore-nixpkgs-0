From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-monochrome-emoji: use installFonts, rootDir
Date: Sun, 31 May 2026 01:27:53 +0000
Message-ID: <513776.r4396234468@nixpkgs.nixlore.dev>
In-Reply-To: <513776@nixpkgs.nixlore.dev>
References: <513776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513776#pullrequestreview-4396234468
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 77        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/ pancaek)   Gid: (  100/   users)
│  
│ -Modify: 2026-05-31 01:25:50.873886245 +0000
│ +Modify: 2026-05-31 01:26:06.863832890 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -noto
│ │ │ +truetype
│ │ │   --- result-local/share/fonts/noto
│ │ ├── +++ result-remote/share/fonts/truetype
│ │ │ ├── file list
│ │ │ │ @@ -1 +1 @@
│ │ │ │ +NotoEmoji[wght].ttf
│ │ │ │ -NotoEmoji.ttf
```

only diff is moving stuff around, files seem fine!

Reviewed-by: pancaek <pancaek@users.noreply.github.com>
