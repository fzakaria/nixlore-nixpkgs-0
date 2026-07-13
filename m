From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move python modules to `pkgs/development/python-modules`
Date: Mon, 13 Jul 2026 04:01:50 +0000
Message-ID: <483858.rc3567962982@nixpkgs.nixlore.dev>
In-Reply-To: <483858.patch.af65b98ffd14@nixpkgs.nixlore.dev>
References: <483858@nixpkgs.nixlore.dev> <483858.patch.af65b98ffd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483858#discussion_r3567962982
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ec2instanceconnectcli/default.nix b/pkgs/development/python-modules/ec2instanceconnectcli/default.nix

I assume this one shouldn't be in python3Packages either since it claims to be a CLI.
