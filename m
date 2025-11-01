From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Sat, 01 Nov 2025 08:01:49 +0000
Message-ID: <453976.rc2483188085@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.2af6de63ab2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2483188085
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix

For something like this, standard practice would be to use fetch patch instead of vendoring the file
