From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: Fix incorrect shebang at build time
Date: Tue, 13 Jan 2026 08:23:20 +0000
Message-ID: <479469.c3742776504@nixpkgs.nixlore.dev>
In-Reply-To: <479469@nixpkgs.nixlore.dev>
References: <479469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479469#issuecomment-3742776504
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would do it then. That code path is only taken when `ulimit -n` is set to below 4096, and the daemon is normally configured to raise its own limits significantly higher. Single user Nix not doing this is arguably a Nix bug.
