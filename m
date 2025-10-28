From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.bleak: enable darwin build
Date: Tue, 28 Oct 2025 14:40:15 +0000
Message-ID: <456469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456469
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently python3Packages.bleak build is enabled only on Linux, but it could work on Darwin too.

We would need to package the following missing Python packages:

```
pyobjc-framework-CoreBluetooth
pyobjc-framework-libdispatch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456469
