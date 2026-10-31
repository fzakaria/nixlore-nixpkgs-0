From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 31 Oct 2026 22:23:45 +0000
Message-ID: <581558.c6549938042@nixpkgs.nixlore.dev>
In-Reply-To: <581558@nixpkgs.nixlore.dev>
References: <581558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581558#issuecomment-6549938042
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kybe236 are there remaining `facebook` -> `meta` changes? those could be grouped together in a single pr. Noticed a lot of thoses in the previous batch

only 3, don't think it's worth it for only those 3 that are left

```json
{
  "package": {
    "set": "python3Packages",
    "name": "ax-platform",
    "fullName": "python3Packages.ax-platform",
    "repository": {
      "owner": "facebook",
      "repository": "ax"
    },
    "location": {
      "line": "143",
      "file": "/home/kybe/git/nixpkgs/pkgs/development/python-modules/ax-platform/default.nix"
    },
    "rev": "refs/tags/1.3.1",
    "tag": "1.3.1"
  },
  "raw": {
    "archivedAt": null,
    "repository": {
      "owner": "meta",
      "repository": "Ax"
    }
  },
  "deleted": false,
  "changed": true
}
{
  "package": {
    "set": "python3Packages",
    "name": "prophet",
    "fullName": "python3Packages.prophet",
    "repository": {
      "owner": "facebook",
      "repository": "prophet"
    },
    "location": {
      "line": "67",
      "file": "/home/kybe/git/nixpkgs/pkgs/development/python-modules/prophet/default.nix"
    },
    "rev": "refs/tags/v1.3.0",
    "tag": "v1.3.0"
  },
  "raw": {
    "archivedAt": null,
    "repository": {
      "owner": "meta",
      "repository": "prophet"
    }
  },
  "deleted": false,
  "changed": true
}
{
  "package": {
    "set": null,
    "name": "zstd",
    "fullName": "zstd",
    "repository": {
      "owner": "facebook",
      "repository": "zstd"
    },
    "location": {
      "line": "152",
      "file": "/home/kybe/git/nixpkgs/pkgs/tools/compression/zstd/default.nix"
    },
    "rev": "refs/tags/v1.5.7",
    "tag": "v1.5.7"
  },
  "raw": {
    "archivedAt": null,
    "repository": {
      "owner": "meta",
      "repository": "zstd"
    }
  },
  "deleted": false,
  "changed": true
}
```
