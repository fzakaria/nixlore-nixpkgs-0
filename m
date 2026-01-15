From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackage: seperate pname and version
Date: Thu, 15 Jan 2026 08:41:51 +0000
Message-ID: <479452.rc2693463145@nixpkgs.nixlore.dev>
In-Reply-To: <479452.patch.bac6a4428e73@nixpkgs.nixlore.dev>
References: <479452@nixpkgs.nixlore.dev> <479452.patch.bac6a4428e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479452#discussion_r2693463145
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix

This looks like `pname` should also contain `namePrefix`?
