From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memray: 1.17.2 -> 1.18.0
Date: Sun, 24 Aug 2025 12:48:00 +0000
Message-ID: <436391.c3218083442@nixpkgs.nixlore.dev>
In-Reply-To: <436391@nixpkgs.nixlore.dev>
References: <436391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436391#issuecomment-3218083442
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
-    changelog = "https://github.com/bloomberg/memray/releases/tag/v${src.tag}";
+    changelog = "https://github.com/bloomberg/memray/releases/tag/${src.tag}";
```
