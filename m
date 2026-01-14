From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: setproctitle
Date: Wed, 14 Jan 2026 12:50:17 +0000
Message-ID: <479313.c3749424029@nixpkgs.nixlore.dev>
In-Reply-To: <479313@nixpkgs.nixlore.dev>
References: <479313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479313#issuecomment-3749424029
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing this issue as well when updating a nix config containing the python formatter black as a dependency. Using nixpkgs with ref d351d0653aeb7877273920cd3e823994e7579b0b for python313Packages and latest for everything else fixed it for me for now.

Since the last update to setproctitle happened long before d35d, the cause must be something else
