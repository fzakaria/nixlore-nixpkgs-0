From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix musl build
Date: Sun, 11 Oct 2026 03:10:00 +0000
Message-ID: <572656.c6104898761@nixpkgs.nixlore.dev>
In-Reply-To: <572656@nixpkgs.nixlore.dev>
References: <572656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572656#issuecomment-6104898761
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f37cc68bb3a493d83d6b9cd2fda47fbeb06e22b3 → ea09efaac62a32b3ff368d2cea07621d73d42dbe

Expand this for a reproducible command.
```sh
npb --base f37cc68bb3a493d83d6b9cd2fda47fbeb06e22b3 --head 4fad56296e1e34804ee21c3397d1a78aa4fcf14c --patch 4fad56296e1e34804ee21c3397d1a78aa4fcf14c...ea09efaac62a32b3ff368d2cea07621d73d42dbe -p ffmpeg_4 -p ffmpeg_4-headless -p ffmpeg_5 -p ffmpeg_5-headless -p ffmpeg_6 -p ffmpeg_6-headless -p ffmpeg_7 -p ffmpeg_7-headless -p ffmpeg_8 -p ffmpeg_8-headless -p ffmpeg_9 -p ffmpeg_9-headless -p pkgsMusl.ffmpeg_4-headless -p pkgsMusl.ffmpeg_5-headless -p pkgsMusl.ffmpeg_6-headless -p pkgsMusl.ffmpeg_7-headless -p pkgsMusl.ffmpeg_8-headless -p pkgsMusl.ffmpeg_9-headless -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ➖ · 3 packages (1 unique)
- `ffmpeg_5` = `ffmpeg_5-headless` = `pkgsMusl.ffmpeg_5-headless`

✅ → ✅ · 28 packages
- `ffmpeg_4-headless.tests.pkg-config`
- `ffmpeg_4-headless`
- `ffmpeg_4.tests.pkg-config`
- `ffmpeg_4`
- `ffmpeg_6-headless.tests.pkg-config`
- `ffmpeg_6-headless`
- `ffmpeg_6.tests.pkg-config`
- `ffmpeg_6`
- `ffmpeg_7-headless.tests.pkg-config`
- `ffmpeg_7-headless`
- `ffmpeg_7.tests.pkg-config`
- `ffmpeg_7`
- `ffmpeg_8-headless.tests.pkg-config`
- `ffmpeg_8-headless`
- `ffmpeg_8.tests.pkg-config`
- `ffmpeg_8`
- `ffmpeg_9-headless.tests.pkg-config`
- `ffmpeg_9-headless`
- `ffmpeg_9.tests.pkg-config`
- `ffmpeg_9`
- `pkgsMusl.ffmpeg_4-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_4-headless`
- `pkgsMusl.ffmpeg_6-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_6-headless`
- `pkgsMusl.ffmpeg_7-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_7-headless`
- `pkgsMusl.ffmpeg_8-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_8-headless`

❌ → ✅ · 1 package
- `pkgsMusl.ffmpeg_9-headless`

❔ → ✅ · 1 package
- `pkgsMusl.ffmpeg_9-headless.tests.pkg-config`

### `aarch64-linux`

➖ → ➖ · 3 packages (1 unique)
- `ffmpeg_5` = `ffmpeg_5-headless` = `pkgsMusl.ffmpeg_5-headless`

✅ → ✅ · 28 packages
- `ffmpeg_4-headless.tests.pkg-config`
- `ffmpeg_4-headless`
- `ffmpeg_4.tests.pkg-config`
- `ffmpeg_4`
- `ffmpeg_6-headless.tests.pkg-config`
- `ffmpeg_6-headless`
- `ffmpeg_6.tests.pkg-config`
- `ffmpeg_6`
- `ffmpeg_7-headless.tests.pkg-config`
- `ffmpeg_7-headless`
- `ffmpeg_7.tests.pkg-config`
- `ffmpeg_7`
- `ffmpeg_8-headless.tests.pkg-config`
- `ffmpeg_8-headless`
- `ffmpeg_8.tests.pkg-config`
- `ffmpeg_8`
- `ffmpeg_9-headless.tests.pkg-config`
- `ffmpeg_9-headless`
- `ffmpeg_9.tests.pkg-config`
- `ffmpeg_9`
- `pkgsMusl.ffmpeg_4-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_4-headless`
- `pkgsMusl.ffmpeg_6-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_6-headless`
- `pkgsMusl.ffmpeg_7-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_7-headless`
- `pkgsMusl.ffmpeg_8-headless.tests.pkg-config`
- `pkgsMusl.ffmpeg_8-headless`

❌ → ✅ · 1 package
- `pkgsMusl.ffmpeg_9-headless`

❔ → ✅ · 1 package
- `pkgsMusl.ffmpeg_9-headless.tests.pkg-config`

### `aarch64-darwin`

⏩ → ⏩ · 6 packages (1 unique)
- `pkgsMusl.ffmpeg_4-headless` = `pkgsMusl.ffmpeg_5-headless` = `pkgsMusl.ffmpeg_6-headless` = `pkgsMusl.ffmpeg_7-headless` = `pkgsMusl.ffmpeg_8-headless` = `pkgsMusl.ffmpeg_9-headless`

➖ → ➖ · 2 packages (1 unique)
- `ffmpeg_5` = `ffmpeg_5-headless`

✅ → ✅ · 20 packages
- `ffmpeg_4-headless.tests.pkg-config`
- `ffmpeg_4-headless`
- `ffmpeg_4.tests.pkg-config`
- `ffmpeg_4`
- `ffmpeg_6-headless.tests.pkg-config`
- `ffmpeg_6-headless`
- `ffmpeg_6.tests.pkg-config`
- `ffmpeg_6`
- `ffmpeg_7-headless.tests.pkg-config`
- `ffmpeg_7-headless`
- `ffmpeg_7.tests.pkg-config`
- `ffmpeg_7`
- `ffmpeg_8-headless.tests.pkg-config`
- `ffmpeg_8-headless`
- `ffmpeg_8.tests.pkg-config`
- `ffmpeg_8`
- `ffmpeg_9-headless.tests.pkg-config`
- `ffmpeg_9-headless`
- `ffmpeg_9.tests.pkg-config`
- `ffmpeg_9`
