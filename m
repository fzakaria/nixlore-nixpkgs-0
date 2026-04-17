From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] optiland: init at 0.6.0
Date: Fri, 17 Apr 2026 12:51:48 +0000
Message-ID: <509199.c4268125632@nixpkgs.nixlore.dev>
In-Reply-To: <509199@nixpkgs.nixlore.dev>
References: <509199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509199#issuecomment-4268125632
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I convinced myself it is better to do it this way. Now commit log is more concise, and top-level's `optiland/package.nix` expression is also using `stdenvNoCC.mkDerivation`.
