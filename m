From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparsePackages: init at 7.12.1
Date: Sat, 07 Mar 2026 18:01:09 +0000
Message-ID: <486083.rc2900155989@nixpkgs.nixlore.dev>
In-Reply-To: <486083@nixpkgs.nixlore.dev>
References: <486083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486083#discussion_r2900155989
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/7.12.nix b/pkgs/development/libraries/science/math/suitesparse/7.12.nix

Can't we use config.cudaSupport directly? Or name it cudaSupport, as it seems more prevalent in nixpkgs.
