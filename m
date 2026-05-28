From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/nginx: make nginx more configurable with new options
Date: Thu, 28 May 2026 13:42:42 +0000
Message-ID: <525211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - pidFile
 - commonHttpIncludes
 - daemon
 - read-only access to config file

Those are, in particular, useful to adapt generated nginx config for non-nixos systems (using https://github.com/numtide/system-manager)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525211
base-commit: c0535795e79a5d936539230ef418c03f5c586b7f
