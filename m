From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: 5.34.2 -> 5.35.0
Date: Tue, 11 Aug 2026 12:37:34 +0000
Message-ID: <551176.c5253252151@nixpkgs.nixlore.dev>
In-Reply-To: <551176@nixpkgs.nixlore.dev>
References: <551176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551176#issuecomment-5253252151
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval comparison shows 11 changed packages: https://github.com/NixOS/nixpkgs/actions/runs/31403563211/attempts/1#summary-93505654338

![Screenshot_20260811-132505.png](https://github.com/user-attachments/assets/85bb81cf-fc8d-45ca-a40e-fab6056e136a)

For some reason the comparison artifact only has `["cpp-utilities"]` in `packages.json` though, which seems odd. `changed-paths.json` has the full diff though:

```json
{
  "attrdiff": {
    "added": [],
    "changed": [
      "cpp-utilities",
      "kdePackages.qtforkawesome",
      "kdePackages.qtutilities",
      "libsForQt5.qtforkawesome",
      "libsForQt5.qtutilities",
      "qt6Packages.qtforkawesome",
      "qt6Packages.qtutilities",
      "syncthingtray",
      "syncthingtray-minimal",
      "tageditor",
      "tagparser"
    ],
    "removed": []
  },
  "attrdiffByKernel": {
    "darwin": {
      "added": [],
      "changed": [
        "cpp-utilities",
        "kdePackages.qtforkawesome",
        "kdePackages.qtutilities",
        "libsForQt5.qtforkawesome",
        "libsForQt5.qtutilities",
        "qt6Packages.qtforkawesome",
        "qt6Packages.qtutilities",
        "syncthingtray",
        "syncthingtray-minimal",
        "tageditor",
        "tagparser"
      ],
      "removed": []
    },
    "linux": {
      "added": [],
      "changed": [
        "cpp-utilities",
        "kdePackages.qtforkawesome",
        "kdePackages.qtutilities",
        "libsForQt5.qtforkawesome",
        "libsForQt5.qtutilities",
        "qt6Packages.qtforkawesome",
        "qt6Packages.qtutilities",
        "syncthingtray",
        "syncthingtray-minimal",
        "tageditor",
        "tagparser"
      ],
      "removed": []
    }
  },
  "attrdiffByPlatform": {
    "aarch64-darwin": {
      "added": [],
      "changed": [
        "cpp-utilities",
        "kdePackages.qtforkawesome",
        "kdePackages.qtutilities",
        "libsForQt5.qtforkawesome",
        "libsForQt5.qtutilities",
        "qt6Packages.qtforkawesome",
        "qt6Packages.qtutilities",
        "syncthingtray-minimal",
        "syncthingtray",
        "tageditor",
        "tagparser"
      ],
      "removed": []
    },
    "aarch64-linux": {
      "added": [],
      "changed": [
        "cpp-utilities",
        "kdePackages.qtforkawesome",
        "kdePackages.qtutilities",
        "libsForQt5.qtforkawesome",
        "libsForQt5.qtutilities",
        "qt6Packages.qtforkawesome",
        "qt6Packages.qtutilities",
        "syncthingtray-minimal",
        "syncthingtray",
        "tageditor",
        "tagparser"
      ],
      "removed": []
    },
    "x86_64-linux": {
      "added": [],
      "changed": [
        "cpp-utilities",
        "kdePackages.qtforkawesome",
        "kdePackages.qtutilities",
        "libsForQt5.qtforkawesome",
        "libsForQt5.qtutilities",
        "qt6Packages.qtforkawesome",
        "qt6Packages.qtutilities",
        "syncthingtray-minimal",
        "syncthingtray",
        "tageditor",
        "tagparser"
      ],
      "removed": []
    }
  },
  "labels": {
    "10.rebuild-darwin-stdenv": false,
    "10.rebuild-darwin: 0": false,
    "10.rebuild-darwin: 1": false,
    "10.rebuild-darwin: 1-10": false,
    "10.rebuild-darwin: 1001-2500": false,
    "10.rebuild-darwin: 101-500": false,
    "10.rebuild-darwin: 11-100": true,
    "10.rebuild-darwin: 2501-5000": false,
    "10.rebuild-darwin: 5001+": false,
    "10.rebuild-darwin: 501+": false,
    "10.rebuild-darwin: 501-1000": false,
    "10.rebuild-linux-stdenv": false,
    "10.rebuild-linux: 0": false,
    "10.rebuild-linux: 1": false,
    "10.rebuild-linux: 1-10": false,
    "10.rebuild-linux: 1001-2500": false,
    "10.rebuild-linux: 101-500": false,
    "10.rebuild-linux: 11-100": true,
    "10.rebuild-linux: 2501-5000": false,
    "10.rebuild-linux: 5001+": false,
    "10.rebuild-linux: 501+": false,
    "10.rebuild-linux: 501-1000": false,
    "10.rebuild-nixos-tests": false
  },
  "rebuildCountByKernel": {
    "darwin": 11,
    "linux": 11
  },
  "rebuildsByKernel": {
    "darwin": [
      "cpp-utilities",
      "kdePackages.qtforkawesome",
      "kdePackages.qtutilities",
      "libsForQt5.qtforkawesome",
      "libsForQt5.qtutilities",
      "qt6Packages.qtforkawesome",
      "qt6Packages.qtutilities",
      "syncthingtray",
      "syncthingtray-minimal",
      "tageditor",
      "tagparser"
    ],
    "linux": [
      "cpp-utilities",
      "kdePackages.qtforkawesome",
      "kdePackages.qtutilities",
      "libsForQt5.qtforkawesome",
      "libsForQt5.qtutilities",
      "qt6Packages.qtforkawesome",
      "qt6Packages.qtutilities",
      "syncthingtray",
      "syncthingtray-minimal",
      "tageditor",
      "tagparser"
    ]
  },
  "rebuildsByPlatform": {
    "aarch64-darwin": [
      "cpp-utilities",
      "kdePackages.qtforkawesome",
      "kdePackages.qtutilities",
      "libsForQt5.qtforkawesome",
      "libsForQt5.qtutilities",
      "qt6Packages.qtforkawesome",
      "qt6Packages.qtutilities",
      "syncthingtray-minimal",
      "syncthingtray",
      "tageditor",
      "tagparser"
    ],
    "aarch64-linux": [
      "cpp-utilities",
      "kdePackages.qtforkawesome",
      "kdePackages.qtutilities",
      "libsForQt5.qtforkawesome",
      "libsForQt5.qtutilities",
      "qt6Packages.qtforkawesome",
      "qt6Packages.qtutilities",
      "syncthingtray-minimal",
      "syncthingtray",
      "tageditor",
      "tagparser"
    ],
    "x86_64-linux": [
      "cpp-utilities",
      "kdePackages.qtforkawesome",
      "kdePackages.qtutilities",
      "libsForQt5.qtforkawesome",
      "libsForQt5.qtutilities",
      "qt6Packages.qtforkawesome",
      "qt6Packages.qtutilities",
      "syncthingtray-minimal",
      "syncthingtray",
      "tageditor",
      "tagparser"
    ]
  }
}
```

IIRC nixpkgs-review should use `changed-paths.json` from the comparison artifact, unless you specify local eval.
