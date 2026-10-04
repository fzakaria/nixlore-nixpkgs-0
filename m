From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sherpa-onnx: 1.13.3 -> 1.13.8, add offline recognition passthru test
Date: Sun, 04 Oct 2026 21:47:55 +0000
Message-ID: <570113.c5984745190@nixpkgs.nixlore.dev>
In-Reply-To: <570113@nixpkgs.nixlore.dev>
References: <570113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570113#issuecomment-5984745190
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`923cb5f`](https://github.com/Defelo/nixpkgs-review-gha/commit/923cb5fae0cdcc06e99ece43c049d2a78e99e986))

Command: `nixpkgs-review pr 570113 --tests`
Commit: [`a05932410f1df535dd3b808464bc2df196e515ca`](https://github.com/NixOS/nixpkgs/commit/a05932410f1df535dd3b808464bc2df196e515ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a05932410f1df535dd3b808464bc2df196e515ca..pull/570113/head))
Merge: [`afa7899e67f6eab3e9b821778743cdd7358888f6`](https://github.com/NixOS/nixpkgs/commit/afa7899e67f6eab3e9b821778743cdd7358888f6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/37232266285/attempts/1

---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- frigate.tests.frigate

  :white_check_mark: 1 test built:

- sherpa-onnx.tests.offlineRecognition

  :white_check_mark: 4 packages built:

- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
- frigate

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on master):

- frigate.tests.frigate

  :white_check_mark: 1 test built:

- sherpa-onnx.tests.offlineRecognition

  :white_check_mark: 4 packages built:

- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
- frigate

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 test built:

- sherpa-onnx.tests.offlineRecognition

  :white_check_mark: 3 packages built:

- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
