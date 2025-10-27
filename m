From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Don't filter out dependencies with `npm:` versions renaming packages
Date: Mon, 27 Oct 2025 12:55:18 +0000
Message-ID: <456192.rc2465561134@nixpkgs.nixlore.dev>
In-Reply-To: <456192.patch.a66775ec33a5@nixpkgs.nixlore.dev>
References: <456192@nixpkgs.nixlore.dev> <456192.patch.a66775ec33a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456192#discussion_r2465561134
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix

Or should we build an `npm:` alias again in this case, when it originally was one? 
I'm not sure what these versions are used for, with this change it just puts the correct version number into the resulting `package.json`, but maybe we should put `npm:${npmVersion[1]}@${dependencyPackageObj.version}` instead? 🤔
