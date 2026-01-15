From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackage: seperate pname and version
Date: Thu, 15 Jan 2026 10:55:52 +0000
Message-ID: <479452.rc2693920341@nixpkgs.nixlore.dev>
In-Reply-To: <479452.rc2693463145@nixpkgs.nixlore.dev>
References: <479452@nixpkgs.nixlore.dev> <479452.rc2693463145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479452#discussion_r2693920341
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix

Was worried that `version` could be `null`, but if it evals fine its good to go from me.
