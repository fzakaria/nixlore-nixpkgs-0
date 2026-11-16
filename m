From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Mon, 16 Nov 2026 14:07:54 +0000
Message-ID: <587740.c6918717607@nixpkgs.nixlore.dev>
In-Reply-To: <587740@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#issuecomment-6918717607
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is github rendering this wrong or something? I still see this line removed in the latest diff:

```
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
       pname
       version
       src
-      patches
       ;
```

It should be restored, and a new hash should be generated.
