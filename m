From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: workaround of release circle
Date: Thu, 04 Sep 2025 12:21:59 +0000
Message-ID: <438943.c3253440423@nixpkgs.nixlore.dev>
In-Reply-To: <438943@nixpkgs.nixlore.dev>
References: <438943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438943#issuecomment-3253440423
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438943`
Commit: [`e6814a8b368368fb4eda300afdab3b07c0e8d341`](https://github.com/NixOS/nixpkgs/commit/e6814a8b368368fb4eda300afdab3b07c0e8d341) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6814a8b368368fb4eda300afdab3b07c0e8d341..pull/438943/head))
Merge: [`9349b3166e375ef2f88d7ab54159e4dee6da8896`](https://github.com/NixOS/nixpkgs/commit/9349b3166e375ef2f88d7ab54159e4dee6da8896)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17463436389

---
### `x86_64-linux`

  :x: 1 package failed to build:

- yandex-music

---

Error logs: `x86_64-linux`

yandex-music
<pre>Blocks = 75

  0%      6% 7 - icudtl.dat                    11% 25 - locales/fil.pak                          16% 48 - locales/ru.pak                         22% 65 - resources/app.asar                             29% 65 - resources/app.asar                             36% 71 - ffmpeg.dll                     40% 75 - vk_swiftshader.dll                             43% 77 - ?????? ??????.exe                            46% 77 - ?????? ??????.exe                            49% 77 - ?????? ??????.exe                            52% 77 - ?????? ??????.exe                            55% 77 - ?????? ??????.exe                            58% 77 - ?????? ??????.exe                            61% 77 - ?????? ??????.exe                            64% 77 - ?????? ??????.exe                            67% 77 - ?????? ??????.exe                            71% 77 - ?????? ??????.exe                            74% 77 - ?????? ??????.exe                            77% 77 - ?????? ??????.exe                            80% 77 - ?????? ??????.exe                            83% 77 - ?????? ??????.exe                            86% 77 - ?????? ??????.exe                            90% 77 - ?????? ??????.exe                            93% 77 - ?????? ??????.exe                            96% 77 - ?????? ??????.exe                            98% 77 - ?????? ??????.exe                           Everything is Ok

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

  0%      8% 11 - locales/bg.pak                         15% 42 - locales/nb.pak                         23% 65 - resources/app.asar                             34% 68 - v8_context_snapshot.bin                                  38% 73 - libGLESv2.dll                        44% 77 - ?????? ??????.exe                            48% 77 - ?????? ??????.exe                            52% 77 - ?????? ??????.exe                            56% 77 - ?????? ??????.exe                            61% 77 - ?????? ??????.exe                            65% 77 - ?????? ??????.exe                            70% 77 - ?????? ??????.exe                            74% 77 - ?????? ??????.exe                            79% 77 - ?????? ??????.exe                            83% 77 - ?????? ??????.exe                            87% 77 - ?????? ??????.exe                            93% 77 - ?????? ??????.exe                            98% 77 - ?????? ??????.exe                           Everything is Ok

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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
