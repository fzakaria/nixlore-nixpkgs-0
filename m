From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Sat, 15 Aug 2026 15:51:56 +0000
Message-ID: <534611.rc3789695581@nixpkgs.nixlore.dev>
In-Reply-To: <534611.rc3699713276@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev> <534611.rc3699713276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#discussion_r3789695581
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix

I actually tried that, but upstream removed the `-pdf` jar, so further adaptions would be required. As this version would never be built by hydra or tested by users, I really don't like to further do this here.
