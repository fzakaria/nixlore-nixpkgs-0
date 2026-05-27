From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beon: use installFonts
Date: Wed, 27 May 2026 09:02:13 +0000
Message-ID: <524169.r4370959941@nixpkgs.nixlore.dev>
In-Reply-To: <524169@nixpkgs.nixlore.dev>
References: <524169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524169#pullrequestreview-4370959941
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 59        	Blocks: 0          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-05-27 09:00:22.734978259 +0000
│ +Modify: 2026-05-27 09:00:23.429485031 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1,3 +1,2 @@
│ │ │ -fonts.dir
│ │ │ -fonts.scale
│ │ │ +opentype
│ │ │  truetype
│ │ │   --- result-local/share/fonts/truetype
│ │ ├── +++ result-remote/share/fonts/truetype
│ │ │ │   --- result-local/share/fonts/truetype/Beon-Regular.ttf
│ │ │ ├── +++ result-remote/share/fonts/truetype/Beon-Regular.ttf
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │  
│ │ │ │ │    Size: 102984    	Blocks: 208        IO Block: 4096   regular file
│ │ │ │ │ +Device: 259,3	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ -Device: 259,3	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │  
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
