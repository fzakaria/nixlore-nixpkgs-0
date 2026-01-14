From: "gusjengis" <gusjengis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] hyprlog v0.1.0
Date: Wed, 14 Jan 2026 00:13:58 +0000
Message-ID: <479859.c3747107245@nixpkgs.nixlore.dev>
In-Reply-To: <479859@nixpkgs.nixlore.dev>
References: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859#issuecomment-3747107245
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pkgs/by-name/hy/hyprlog: File package.nix at line 19 contains the nix search path expression "<nixpkgs>" which may point outside the directory of that package.

Looks like there is an issue with the way I pulled in the version of cargo I need. Odd that it's failing builds, since this works for me locally.
