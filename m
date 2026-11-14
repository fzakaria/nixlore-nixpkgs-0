From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libixion, liborcus: fix darwin build
Date: Sat, 14 Nov 2026 15:01:04 +0000
Message-ID: <587351.c6879305865@nixpkgs.nixlore.dev>
In-Reply-To: <587351@nixpkgs.nixlore.dev>
References: <587351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587351#issuecomment-6879305865
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · fa8f3b501e96677f413d9c1f8f6eca956da73787 → 2ecea98898d12df9cc9d3ec2da80fffb51703c5a
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base fa8f3b501e96677f413d9c1f8f6eca956da73787 --head 78a008762fc164269e6d7cf79e97be7e37f02b9c --patch 78a008762fc164269e6da
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 24 packages (20 unique)
- `collabora-desktop`
- `collabora-online`
- `convertx`
- `gotenberg.tests.gotenberg`
- `gotenberg`
- `libixion`
- `liborcus`
- `libreoffice-collabora`
- `libreoffice-qt-unwrapped` = `libreoffice-qt-stable-unwrapped`
- `libreoffice-qt` = `libreoffice-qt-stable`
- `libreoffice-unwrapped` = `libreoffice-stable-unwrapped`
- `libreoffice` = `libreoffice-stable`
- `lomiri.lomiri-docviewer-app.tests.vm`
- `lomiri.lomiri-docviewer-app`
- `paperwork`
- `python313Packages.paperwork-backend`
- `python313Packages.paperwork-shell`
- `python314Packages.paperwork-backend`
- `python314Packages.paperwork-shell`
- `unoconv`

### `aarch64-linux`

✅ → ✅ · 24 packages (20 unique)
- `collabora-desktop`
- `collabora-online`
- `convertx`
- `gotenberg.tests.gotenberg`
- `gotenberg`
- `libixion`
- `liborcus`
- `libreoffice-collabora`
- `libreoffice-qt-unwrapped` = `libreoffice-qt-stable-unwrapped`
- `libreoffice-qt` = `libreoffice-qt-stable`
- `libreoffice-unwrapped` = `libreoffice-stable-unwrapped`
- `libreoffice` = `libreoffice-stable`
- `lomiri.lomiri-docviewer-app.tests.vm`
- `lomiri.lomiri-docviewer-app`
- `paperwork`
- `python313Packages.paperwork-backend`
- `python313Packages.paperwork-shell`
- `python314Packages.paperwork-backend`
- `python314Packages.paperwork-shell`
- `unoconv`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `liborcus`

❌ → ✅ · 1 package
- `libixion`
