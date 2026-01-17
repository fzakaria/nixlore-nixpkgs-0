From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] qcad: fix icon display with substituteInPlace and clean up redundant code
Date: Sat, 17 Jan 2026 07:43:55 +0000
Message-ID: <480937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480937
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qcad: fix icon display with substituteInPlace and clean up redundant code

- Replace the single-line patch with `substituteInPlace` in installPhase (more lightweight, no patch file needed)
- Fix Icon field in qcad.desktop by replacing 'Icon=org.qcad.QCAD' with 'Icon=qcad'
- Remove redundant install of qcad_icon.png to pixmaps (unnecessary as SVG icon is already installed to standard hicolor path)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480937
base-commit: 62b115397ad52504108116da8e005821e4632185
