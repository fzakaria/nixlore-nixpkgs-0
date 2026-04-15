From: "Stas Lyakhov" <nix@lyakhovs.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipsec1,chipsec: preserve chipsec1; chipsec 1.13.20 -> 2.0.2
Date: Wed, 15 Apr 2026 07:38:20 +0000
Message-ID: <510210.patch.1688cfd10667@nixpkgs.nixlore.dev>
In-Reply-To: <510210@nixpkgs.nixlore.dev>
References: <510210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510210/commits/1688cfd10667a248f92ff7c5eeda2483fdf01004
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still want to keep chipsec1 since support of
some older platforms is dropped in chipsec2.

References:
- https://github.com/chipsec/chipsec/tree/main?tab=readme-ov-file#legacy-support-chipsec1-branch
---
[nixlore: this commit changes 52113 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/1688cfd10667a248f92ff7c5eeda2483fdf01004.patch
