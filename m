From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicksand: use installFonts
Date: Wed, 03 Jun 2026 23:21:20 +0000
Message-ID: <527777.r4423487439@nixpkgs.nixlore.dev>
In-Reply-To: <527777@nixpkgs.nixlore.dev>
References: <527777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527777#pullrequestreview-4423487439
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
/nix/store/4bka33h53ahf3d31lgvca3bfaagyv58k-quicksand-2.0-unstable-2021-01-15
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 77        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-06-03 23:19:17.738375202 +0000
│ +Modify: 2026-06-03 23:19:34.357044778 +0000
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -quicksand
│ │ │ +truetype
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
