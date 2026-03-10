From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakefs: init at 1.79.0
Date: Tue, 10 Mar 2026 15:28:15 +0000
Message-ID: <493539.rc2912591274@nixpkgs.nixlore.dev>
In-Reply-To: <493539.patch.85744ca11da6@nixpkgs.nixlore.dev>
References: <493539@nixpkgs.nixlore.dev> <493539.patch.85744ca11da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493539#discussion_r2912591274
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lakefs/package.nix b/pkgs/by-name/la/lakefs/package.nix

It looks like this isn't needed (at least on latest master) and specifying `npmDepsHash` should be enough
