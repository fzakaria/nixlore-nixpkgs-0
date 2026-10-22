From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv4: 4.13.0 -> 4.14.0
Date: Thu, 22 Oct 2026 17:57:03 +0000
Message-ID: <577478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577478
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/opencv/opencv/releases/tag/4.14.0

- ippicv follows upstream: x86_64-linux moves to 2026.0.0, each platform now
  has its own commit in opencv_3rdparty, and the files get their md5 (it was
  empty), which is part of the name the OpenCV download cache looks for.
- Drop the two contrib backports that are part of 4.14.0
  (opencv/opencv_contrib#4130 and #4097).

Tested on x86_64-linux: `opencv4`, `opencv4.tests.withIpp` (reports
Intel IPP 2026.0.0), `opencv4.tests.pythonEnabled`,
`opencv4.tests.opencv4-tests` (all passed).

Assisted-by: Claude Code (claude-opus-5-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577478
base-commit: a074ad62f605602dce553a39f157b41aa64f4532
