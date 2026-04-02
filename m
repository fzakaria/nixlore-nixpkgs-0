From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minizip-ng: seperate into minizip-ng und minizip-ng-compat
Date: Thu, 02 Apr 2026 17:49:46 +0000
Message-ID: <506069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506069
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently minizip-ng builds with `MZ_LIB_SUFFIX='-ng'` and `MZ_COMPAT='ON'`. This does not work very well since we are unable to do a plug-in replacement of `minizip` with `minizip-ng` but are still forced to enable compat. 

We should do what fedora (and many other packagers) did and separate `minizip-ng` into `minizip-ng` and `minizip-ng-compat`.

Fedora pkg: https://src.fedoraproject.org/rpms/minizip-ng/blob/rawhide/f/minizip-ng.spec

Related issues:
- https://github.com/NixOS/nixpkgs/issues/263750
- https://github.com/NixOS/nixpkgs/issues/504723
- https://github.com/NixOS/nixpkgs/issues/500611

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506069
