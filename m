From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-concourse-adaptor: init at v0.6.6
Date: Fri, 06 Mar 2026 09:55:33 +0000
Message-ID: <491461.rc2894866155@nixpkgs.nixlore.dev>
In-Reply-To: <491461.patch.914adbd3fb37@nixpkgs.nixlore.dev>
References: <491461@nixpkgs.nixlore.dev> <491461.patch.914adbd3fb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491461#discussion_r2894866155
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-concourse-adaptor/package.nix b/pkgs/by-name/ra/radicle-concourse-adaptor/package.nix

Please use the `fetchFromRadicle` fetcher instead. Also, `seed.radicle.garden` is a deprecated alias for `iris.radicle.xyz`, so please use that.
