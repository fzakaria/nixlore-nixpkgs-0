From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Tue, 17 Nov 2026 23:37:48 +0000
Message-ID: <582349.c6964242736@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#issuecomment-6964242736
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh one thing we forgot here, the new `keep` build feature.

```
@@ -73,7 +78,6 @@
     "rocks"
     "s3"
     "redis"
+    "keep"
     "azure"
     "nats"
   ]
```
