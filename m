From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient-frontend: init at 2.0.1
Date: Sun, 08 Nov 2026 21:27:34 +0000
Message-ID: <579641.c6727356249@nixpkgs.nixlore.dev>
In-Reply-To: <579641@nixpkgs.nixlore.dev>
References: <579641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579641#issuecomment-6727356249
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could have been left in place with

pkgs/by-name/gr/gradient-server/package.nix

```nix
{ gradient }: gradient.passthru.frontend
```
