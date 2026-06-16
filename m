From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts: add coverage script
Date: Tue, 16 Jun 2026 08:41:37 +0000
Message-ID: <530162.c4716596031@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162#issuecomment-4716596031
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also I'm not in love with the shape of this currently. obviously want to hide non-existents attrs bu its 1:40am right now so I will sleep :)

```json
[
  {
    "attributes": {
      "common": {
        "__structuredAttrs": false,
        "parallel": {
          "enableParallelBuilding": false,
          "enableParallelChecking": false,
          "enableParallelInstalling": false
        },
        "strictDeps": true,
        "usesRunHooks": {}
      },
      "go": {},
      "node": {},
      "python": {
        "pyproject": true,
        "pythonImportsCheck": false
      },
      "rust": {},
      "src": {
        "srihash": true
      },
      "stdenv": {
        "NIX_CFLAGS_COMPILE": false
      }
    },
    "name": "umap-3.7.3",
    "outputs": [
      "out",
      "dist"
    ],
    "pname": "umap",
    "version": "3.7.3"
  },
  {
    "attributes": {
      "common": {
        "__structuredAttrs": true,
        "parallel": {
          "enableParallelBuilding": true,
          "enableParallelChecking": true,
          "enableParallelInstalling": true
        },
        "strictDeps": true,
        "usesRunHooks": {
          "fixupPhase": true,
          "installPhase": true
        }
      },
      "go": {},
      "node": {},
      "python": {},
      "rust": {},
      "src": {
        "srihash": true
      },
      "stdenv": {
        "NIX_CFLAGS_COMPILE": true
      }
    },
    "name": "vg-1.74.1",
    "outputs": [
      "out"
    ],
    "pname": "vg",
    "version": "1.74.1"
  },
  {
    "attributes": {
      "common": {
        "__structuredAttrs": false,
        "parallel": {
          "enableParallelBuilding": false,
          "enableParallelChecking": false,
          "enableParallelInstalling": false
        },
        "strictDeps": false,
        "usesRunHooks": {
          "buildPhase": true,
          "configurePhase": true,
          "installPhase": true
        }
      },
      "go": {},
      "node": {},
      "python": {},
      "rust": {},
      "src": {
        "srihash": true
      },
      "stdenv": {
        "NIX_CFLAGS_COMPILE": false
      }
    },
    "name": "vscode-extension-teamtype-teamtype-0.8.2",
    "outputs": [
      "out"
    ],
    "pname": "vscode-extension-teamtype-teamtype",
    "version": "0.8.2"
  }
  {
    "attributes": {
      "common": {
        "__structuredAttrs": false,
        "parallel": {
          "enableParallelBuilding": false,
          "enableParallelChecking": false,
          "enableParallelInstalling": false
        },
        "strictDeps": true,
        "usesRunHooks": {
          "configurePhase": true
        }
      },
      "go": {},
      "node": {},
      "python": {},
      "rust": {},
      "src": {
        "srihash": true
      },
      "stdenv": {
        "NIX_CFLAGS_COMPILE": false
      }
    },
    "name": "stract-0-unstable-2025-03-24",
    "outputs": [
      "out"
    ],
    "pname": "stract",
    "version": "0-unstable-2025-03-24"
  }
]
```
