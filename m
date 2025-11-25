From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-25.05] jocalsend: init at 1.6.1803"
Date: Tue, 25 Nov 2025 17:43:44 +0000
Message-ID: <465003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465003
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#435413

According to #462862 this doesn't actually worked - and never did on 25.05. So let's just revert that and call it a day.

Closes #462862

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465003
base-commit: 1fa2df930eac1bf9394f056cfebb47816e915e78
