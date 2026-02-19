From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: split into caido-cli and caido-desktop
Date: Thu, 19 Feb 2026 17:46:00 +0000
Message-ID: <492185.c3928842248@nixpkgs.nixlore.dev>
In-Reply-To: <492185@nixpkgs.nixlore.dev>
References: <492185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492185#issuecomment-3928842248
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492185`
Commit: [`135a55521652094a652edaa3470cb3149bbe0871`](https://github.com/NixOS/nixpkgs/commit/135a55521652094a652edaa3470cb3149bbe0871) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/135a55521652094a652edaa3470cb3149bbe0871..pull/492185/head))
Merge: [`599eee6a755adc529f2082dd76c61238ea1207e0`](https://github.com/NixOS/nixpkgs/commit/599eee6a755adc529f2082dd76c61238ea1207e0)

Logs: https://github.com/M0streng0/nixpkgs-review-gha/actions/runs/22193026554

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- caido-cli
- caido-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- caido-cli
- caido-desktop

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- caido-desktop

  :white_check_mark: 1 package built:

- caido-cli

---

Error logs: `x86_64-darwin`

caido-desktop
<pre>  timestamp: 2026-02-04 16:35:23.222651240
  last_xid: 2
modified_by[0]: apfs_kext (2236.141.1)
  timestamp: 2026-02-04 16:35:27.628854203
  last_xid: 7
}

  0%      3% 38         8% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     12% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     16% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     20% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     24% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     29% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     34% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     41% 86 - Caido.app/Contents/Resources/bin/caido-cli                                                     44% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           47% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           51% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           54% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           58% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           61% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           66% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           71% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           78% 152 - Caido.app/Contents/Frameworks/ . /Versions/A/Electron Framework                                                                           82% 170         84% 195 - Caido.app/Contents/Frameworks/E . Versions/A/Resources/icudtl.dat                                                                             85% 215         86% 233         86% 254         87% 266         87% 277         87% 288         88% 299         88% 310 - Caido.app/Contents/Frameworks/ . pak:com.apple.cs.CodeDirectory                                                                           88% 321         89% 333         89% 344         89% 353         90% 364         90% 376         92% 424         97% 581 - Caido.app/Contents/Frameworks/E . braries/libvk_swiftshader.dylib                                                                            Everything is Ok

Archives with Warnings: 1

Warnings: 1
Folders: 175
Files: 131
Alternate Streams: 326
Alternate Streams Size: 646316
Size:       463688116
Compressed: 175211857
find: &#x27;Caido 0.55.3/Caido.app&#x27;: No such file or directory
chmod: cannot access &#x27;Caido 0.55.3/Caido.app&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- caido-cli
- caido-desktop
