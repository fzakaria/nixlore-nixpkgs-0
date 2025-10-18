From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warsow, warsow-engine: drop
Date: Sat, 18 Oct 2025 18:33:41 +0000
Message-ID: <450281.r3353717593@nixpkgs.nixlore.dev>
In-Reply-To: <450281@nixpkgs.nixlore.dev>
References: <450281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450281#pullrequestreview-3353717593
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Solving the trivial merge issue:
```diff
<<<<<<< HEAD
  warsow-engine = callPackage ../games/warsow/engine.nix { };

  warsow = callPackage ../games/warsow { };

  wesnoth-devel = callPackage ../by-name/we/wesnoth/package.nix { enableDevel = true; };

=======
>>>>>>> f1d92a9257ea (warsow, warsow-engine: drop)
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
