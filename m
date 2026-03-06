From: "lebensterben" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: remove
Date: Fri, 06 Mar 2026 18:56:52 +0000
Message-ID: <487308.r3905438982@nixpkgs.nixlore.dev>
In-Reply-To: <487308@nixpkgs.nixlore.dev>
References: <487308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487308#pullrequestreview-3905438982
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we decide to remove this package (edit: at a later point, not immediately), we should add `meta.problems` attribute such as

https://github.com/NixOS/nixpkgs/blob/9498030e2fb31480634f3d9c1b8c655034859f0e/pkgs/test/problems/cases/removal-error/default.nix#L14-L16

---

edit: if alternatively we decide to delete this package *right now*, this PR looks good to me.
