From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wqy_zenhei: use installFonts
Date: Wed, 27 May 2026 09:05:39 +0000
Message-ID: <523776.r4370989112@nixpkgs.nixlore.dev>
In-Reply-To: <523776@nixpkgs.nixlore.dev>
References: <523776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523776#pullrequestreview-4370989112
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
│    Size: 61        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-05-27 09:03:59.667699394 +0000
│ +Modify: 2026-05-27 09:04:00.017707636 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -wqy-zenhei.ttc
│ │ │ +truetype
│ │ │   --- result-local/share/fonts/wqy-zenhei.ttc
│ │ ├── +++ result-remote/share/fonts/truetype
│ │ │ ├── stat {}
│ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │  
│ │ │ │ -  Size: 16791251  	Blocks: 32800      IO Block: 4096   regular file
│ │ │ │ -Device: 259,3	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ +  Size: 4096      	Blocks: 8          IO Block: 4096   directory
│ │ │ │ +Device: 259,3	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │  
│ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
