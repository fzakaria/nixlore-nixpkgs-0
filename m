From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencsg: fix runtime loading of libGL
Date: Mon, 30 Nov 2026 23:50:23 +0000
Message-ID: <595136.c7295584138@nixpkgs.nixlore.dev>
In-Reply-To: <595136@nixpkgs.nixlore.dev>
References: <595136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595136#issuecomment-7295584138
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building this locally (against `nixos-unstable` and `master`), there is one failing test remaining:

```
The following tests FAILED:
         32 - fs_uncomplete returns the path unchanged when fs::relative() fails (Failed) fileutils io
```
