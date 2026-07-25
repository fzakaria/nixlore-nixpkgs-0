From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OIDC secret not part of secret credential env vars in Dawarich module
Date: Sat, 25 Jul 2026 09:18:42 +0000
Message-ID: <545545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545545
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `OIDC_CLIENT_SECRET` is left out, see:

https://github.com/NixOS/nixpkgs/blob/e2587caef70cea85dd97d7daab492899902dbf5d/nixos/modules/services/web-apps/dawarich.nix#L133-L146

cc: @diogotcorreia, @tmarkus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545545
