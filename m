From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openskills: init at 1.5.0
Date: Wed, 18 Feb 2026 04:43:44 +0000
Message-ID: <491121.rc2820318477@nixpkgs.nixlore.dev>
In-Reply-To: <491121.patch.3c0b886105f4@nixpkgs.nixlore.dev>
References: <491121@nixpkgs.nixlore.dev> <491121.patch.3c0b886105f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491121#discussion_r2820318477
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openskills/package.nix b/pkgs/by-name/op/openskills/package.nix

Remove `doCheck`, this is enabled by default.
