From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6: fix QtCore import with Qt 6.12 on Darwin
Date: Tue, 10 Nov 2026 17:56:31 +0000
Message-ID: <584657.c6774989051@nixpkgs.nixlore.dev>
In-Reply-To: <584657@nixpkgs.nixlore.dev>
References: <584657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584657#issuecomment-6774989051
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · fd0fc4500c6e5c4a354b1ea416c4954aa3a155e8 → 90b113326f867718e5bc75ca2474b8bfc8a5d131

Expand this for a reproducible command.
```sh
npb --base fd0fc4500c6e5c4a354b1ea416c4954aa3a155e8 --head 9a4d9ce754adbe2109744dae8f4a2f0a970227a7 --patch 9a4d9ce754adbe2109744dae8f4a2f0a970227a7...90b113326f867718e5bc75ca2474b8bfc8a5d131 -p python314Packages.pyqt6 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `python314Packages.pyqt6`

---
Just to make sure this doesn't break the non-Darwin build.
