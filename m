From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev-gothic: use installFonts
Date: Sun, 24 May 2026 20:01:39 +0000
Message-ID: <523743.r4353331248@nixpkgs.nixlore.dev>
In-Reply-To: <523743@nixpkgs.nixlore.dev>
References: <523743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523743#pullrequestreview-4353331248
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
│ -Modify: 2026-05-24 19:59:46.108084861 +0000
│ +Modify: 2026-05-24 20:00:10.828981156 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -udev-gothic
│ │ │ +truetype
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
