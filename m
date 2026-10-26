From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cataclysm-dda-git: Either remove or update
Date: Mon, 26 Oct 2026 15:05:44 +0000
Message-ID: <579261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579261
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ``cataclysm-dda-git`` package hasn't had its source updated since 2024. I think if the intention is for it to remain it should get regularly updated to the latest commits as a package that follows unstable, but I imagine the simpler thing to do is just to remove it. Alternatively, if the goal is just to provide a simpler way to override the git version for people that want to manually update it, I think that should either be documented in the package description or moved to an override of the base package, since otherwise its an unclear package.

@mnacamura @DeeUnderscore @philocalyst

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579261
