From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: remove pytest-xdist due to hangs w/o sandbox
Date: Sat, 18 Apr 2026 21:50:14 +0000
Message-ID: <511212.c4274626297@nixpkgs.nixlore.dev>
In-Reply-To: <511212@nixpkgs.nixlore.dev>
References: <511212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511212#issuecomment-4274626297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change:

```
celery> = 3234 passed, 34 skipped, 350 deselected, 3 xfailed, 65 warnings in 153.45s (0:02:33) =
```

On master:

```
celery> ===== 3234 passed, 34 skipped, 3 xfailed, 116 warnings in 78.13s (0:01:18) =====
```
