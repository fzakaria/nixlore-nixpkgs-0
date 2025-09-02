From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: 0.19.0 -> 0.19.1
Date: Tue, 02 Sep 2025 18:06:17 +0000
Message-ID: <439622.c3246317183@nixpkgs.nixlore.dev>
In-Reply-To: <439622@nixpkgs.nixlore.dev>
References: <439622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439622#issuecomment-3246317183
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isnt the commit message correct ?

As I wrote above, the commit message had everything in one line.

Consider this diff:

```diff
-bolt-launcher: 0.19.0 -> 0.19.1 https://github.com/Adamcake/Bolt/releases/tag/0.19.1
+bolt-launcher: 0.19.0 -> 0.19.1
+
+https://github.com/Adamcake/Bolt/releases/tag/0.19.1
```

This makes an important difference for literally all git tooling.
