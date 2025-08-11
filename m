From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Mon, 11 Aug 2025 14:10:39 +0000
Message-ID: <430436.c3175022086@nixpkgs.nixlore.dev>
In-Reply-To: <430436@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#issuecomment-3175022086
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > how to pass `nixpkgs-vet`
> 
> only by moving the package to `pkgs/by-name`, but it's not necessary at the moment (it's better to move all etcd instances simultaneously, but that's out of this PR's scope). your PR is mergeable anyway

Moving etcd to `pkgs/by-name` would block cross-referencing nix files between `pkgs/by-name` directories. Meaning, re-using parts between packages would not be easy (or possible?). But correct me if I'm wrong. That has been my experience so far. And that's the same reason K3s is kept in the old format for having multiple versions.
