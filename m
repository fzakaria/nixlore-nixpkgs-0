From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.xorg: deprecate package set
Date: Wed, 04 Feb 2026 16:48:55 +0000
Message-ID: <479724.c3848556777@nixpkgs.nixlore.dev>
In-Reply-To: <479724@nixpkgs.nixlore.dev>
References: <479724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479724#issuecomment-3848556777
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on staging due to new `xorg` usage in https://github.com/NixOS/nixpkgs/commit/9b91a9c6dd8aed7b95f6218716efccc4823b2b88.
