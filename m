From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: 3.3.20 -> 3.3.21
Date: Sat, 06 Jun 2026 02:55:13 +0000
Message-ID: <528640.c4637139101@nixpkgs.nixlore.dev>
In-Reply-To: <528640@nixpkgs.nixlore.dev>
References: <528640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528640#issuecomment-4637139101
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528640`
Commit: [`56dc2b2ec61033f79b03cc26e388ec39d161af96`](https://github.com/NixOS/nixpkgs/commit/56dc2b2ec61033f79b03cc26e388ec39d161af96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56dc2b2ec61033f79b03cc26e388ec39d161af96..pull/528640/head))
Merge: [`b20dac5db961ee6bb9489ac608190b07e7e7d009`](https://github.com/NixOS/nixpkgs/commit/b20dac5db961ee6bb9489ac608190b07e7e7d009)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27050541834

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528640-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5wl462b1ygnn4l9jgadr2g7wckvjj5y6-notesnook-3.3.21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528640-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fb8sfcabnkci7f1ir082jz8i61rr4vgk-notesnook-3.3.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- notesnook

---

notesnook
<pre>ID = 4
--
Path = 4.hfs
Type = HFS
Physical Size = 306618368
Method = HFS+
Cluster Size = 4096
Free Space = 3145728
Created = 2026-06-01 07:47:29
Modified = 2026-06-01 07:47:32

  0%      8% 21 - Install Notesnook/Notesnook.app/Contents/Resources/app.asar                                                                      14% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         19% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         26% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         34% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         41% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         48% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         57% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         66% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         76% 180 - Install Notesnook/Notesnook.a . ersions/A/Resources/icudtl.dat                                                                          85% 241 - Install Notesnook/Notesnook.app/ . /Resources/pt_PT.lproj/locale.pak                                                                                97% 274 - Install Notesnook/Notesnook.a . aries/libvk_swiftshader.dylib                                                                        Everything is Ok

Folders: 168
Files: 168
Alternate Streams: 420
Alternate Streams Size: 843465
Size:       301471411
Compressed: 131243922
chmod: cannot access &#x27;Notesnook.app&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- notesnook

---

notesnook
<pre>ID = 4
--
Path = 4.hfs
Type = HFS
Physical Size = 300072960
Method = HFS+
Cluster Size = 4096
Free Space = 3145728
Created = 2026-06-01 07:49:28
Modified = 2026-06-01 07:49:30

  0%      9% 74 - Install Notesnook/Notesnook.app/Contents/Resources/ur.lproj                                                                      16% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         23% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         31% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         39% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         48% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         60% 149 - Install Notesnook/Notesnook.a . Versions/A/Electron Framework                                                                         71% 180 - Install Notesnook/Notesnook.a . ersions/A/Resources/icudtl.dat                                                                          81% 242         94% 274 - Install Notesnook/Notesnook.a . aries/libvk_swiftshader.dylib                                                                         99% 727 - Install Notesnook/Notesnook.app . k:com.apple.cs.CodeEntitlements                                                                            Everything is Ok

Folders: 168
Files: 168
Alternate Streams: 420
Alternate Streams Size: 843471
Size:       294920773
Compressed: 124765870
chmod: cannot access &#x27;Notesnook.app&#x27;: No such file or directory</pre>
