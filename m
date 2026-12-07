From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8168: modernize, install modules through modules_install
Date: Mon, 07 Dec 2026 23:48:30 +0000
Message-ID: <576650.r6231648477@nixpkgs.nixlore.dev>
In-Reply-To: <576650@nixpkgs.nixlore.dev>
References: <576650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576650#pullrequestreview-6231648477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
@@ -8,5 +8,5 @@
                         └── wireless
                             └── realtek
                                 └── r8168
-                                    └── src
-                                        └── r8168.ko.xz
+                                    ├── r8168.ko.cer
+                                    └── r8168.ko.xz
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
