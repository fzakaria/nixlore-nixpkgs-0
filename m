From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: workaround of release circle
Date: Thu, 04 Sep 2025 10:36:44 +0000
Message-ID: <438943.c3253023599@nixpkgs.nixlore.dev>
In-Reply-To: <438943@nixpkgs.nixlore.dev>
References: <438943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438943#issuecomment-3253023599
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438943`
Commit: [`e6814a8b368368fb4eda300afdab3b07c0e8d341`](https://github.com/NixOS/nixpkgs/commit/e6814a8b368368fb4eda300afdab3b07c0e8d341) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6814a8b368368fb4eda300afdab3b07c0e8d341..pull/438943/head))
Merge: [`473a49893d15ebc7c0a7c00533093f0ddf8694c9`](https://github.com/NixOS/nixpkgs/commit/473a49893d15ebc7c0a7c00533093f0ddf8694c9)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17461083431

---
### `x86_64-linux`

  :x: 1 package failed to build:

- yandex-music

---

Error logs: `x86_64-linux`

yandex-music
<pre>Blocks = 75

  0%      6% 7 - icudtl.dat                    10% 23 - locales/fa.pak                         16% 46 - locales/pt-PT.pak                            21% 63 - resources.pak                        28% 65 - resources/app.asar                             36% 71        39% 74        43% 77 - ?????? ??????.exe                            45% 77 - ?????? ??????.exe                            48% 77 - ?????? ??????.exe                            50% 77 - ?????? ??????.exe                            52% 77 - ?????? ??????.exe                            55% 77 - ?????? ??????.exe                            58% 77 - ?????? ??????.exe                            61% 77 - ?????? ??????.exe                            64% 77 - ?????? ??????.exe                            67% 77 - ?????? ??????.exe                            71% 77 - ?????? ??????.exe                            74% 77 - ?????? ??????.exe                            77% 77 - ?????? ??????.exe                            80% 77 - ?????? ??????.exe                            82% 77 - ?????? ??????.exe                            86% 77 - ?????? ??????.exe                            90% 77 - ?????? ??????.exe                            93% 77 - ?????? ??????.exe                            97% 77 - ?????? ??????.exe                           Everything is Ok

Folders: 3
Files: 75
Size:       345941451
Compressed: 103012523
Patching .js chunks
.js chunks patched
Fixing Title
Title Fixed
Replacing Icons
Replaced Icons
Applying patch &#x27;/build/source/patches/0001-Dev-Tools-from-config.patch&#x27;
patching file main/config.js
Hunk #1 FAILED at 4.
1 out of 1 hunk FAILED -- saving rejects to file main/config.js.rej
patching file main/lib/preload.js
Hunk #1 succeeded at 9 with fuzz 1.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- yandex-music

---

Error logs: `aarch64-linux`

yandex-music
<pre>Blocks = 75

  0%      8% 12 - locales/bn.pak                         16% 47        23% 65 - resources/app.asar                             35% 70 - d3dcompiler_47.dll                             40% 75 - vk_swiftshader.dll                             45% 77 - ?????? ??????.exe                            49% 77 - ?????? ??????.exe                            52% 77 - ?????? ??????.exe                            56% 77 - ?????? ??????.exe                            60% 77 - ?????? ??????.exe                            63% 77 - ?????? ??????.exe                            67% 77 - ?????? ??????.exe                            72% 77 - ?????? ??????.exe                            77% 77 - ?????? ??????.exe                            81% 77 - ?????? ??????.exe                            85% 77 - ?????? ??????.exe                            91% 77 - ?????? ??????.exe                            95% 77 - ?????? ??????.exe                           Everything is Ok

Folders: 3
Files: 75
Size:       345941451
Compressed: 103012523
Patching .js chunks
.js chunks patched
Fixing Title
Title Fixed
Replacing Icons
Replaced Icons
Applying patch &#x27;/build/source/patches/0001-Dev-Tools-from-config.patch&#x27;
patching file main/config.js
Hunk #1 FAILED at 4.
1 out of 1 hunk FAILED -- saving rejects to file main/config.js.rej
patching file main/lib/preload.js
Hunk #1 succeeded at 9 with fuzz 1.</pre>
