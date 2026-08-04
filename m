From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbitron: use installFonts
Date: Tue, 04 Aug 2026 21:42:14 +0000
Message-ID: <548634.r4859210537@nixpkgs.nixlore.dev>
In-Reply-To: <548634@nixpkgs.nixlore.dev>
References: <548634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548634#pullrequestreview-4859210537
X-GitHub-Login: Sigmanificient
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
│    Size: 63        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-08-04 21:40:59.264966365 +0000
│ +Modify: 2026-08-04 21:41:22.380831359 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ │   --- result-local/share/fonts/truetype
│ │ ├── +++ result-remote/share/fonts/truetype
│ │ │ ├── file list
│ │ │ │ @@ -1,4 +1,8 @@
│ │ │ │  Orbitron Black.ttf
│ │ │ │  Orbitron Bold.ttf
│ │ │ │  Orbitron Light.ttf
│ │ │ │ +Orbitron Medium.ttf
│ │ │ │ +orbitron-black-webfont.ttf
│ │ │ │ +orbitron-bold-webfont.ttf
│ │ │ │ +orbitron-light-webfont.ttf
│ │ │ │ +orbitron-medium-webfont.ttf
│ │ │ │ -Orbitron Medium.ttf
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
