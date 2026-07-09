From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Remove intel-hybrid-driver and cmrt packages
Date: Thu, 09 Jul 2026 23:29:29 +0000
Message-ID: <540141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540141
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the maintainer for the `vaapi-intel-hybrid` and `cmrt` packages. Intel abandoned upstream development several years ago and the repositories have been archived. 

The only updates on our side have been to keep these compiling with newer GCC versions, and various treewide refactors.

Is anyone depending on these packages for VAAPI support on older Intel hardware? I think the last supported GPU is from the Skylake era.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540141
