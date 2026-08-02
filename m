From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Sun, 02 Aug 2026 17:16:38 +0000
Message-ID: <534611.rc3699845813@nixpkgs.nixlore.dev>
In-Reply-To: <534611.rc3699713276@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev> <534611.rc3699713276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#discussion_r3699845813
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix

I initially started with rewriting 1.2026.3, and then merged the update into it while changing some other details. I see the point but would prefer not having to disassemble this commit in two, which would also require re-generating a separate lockfile for the in-between state.
I keep it in mind for future PRs.
