From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Fri, 24 Apr 2026 17:55:23 +0000
Message-ID: <511803.r4172380231@nixpkgs.nixlore.dev>
In-Reply-To: <511803@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#pullrequestreview-4172380231
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! 🥳 

I have left a few comments/suggestions, please let me know if you need any help or if something isn't clear.

Importantly: you currently have two commits for the package, please make sure to squash them, you only need one commit adding the package.
In the end, you should have two commits (in this order):
- `maintainers: add naurissteins`
- `veila: init at 0.1.4`

Also, if you want your package to be updated automatically by @r-ryantm, you can add `passthru.updateScript = nix-update-script { };` to the derivation.
