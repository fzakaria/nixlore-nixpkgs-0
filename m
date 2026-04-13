From: "raingloom" <raingloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/scanservjs: settings (host/port) ignored in v3.0.4
Date: Mon, 13 Apr 2026 13:36:17 +0000
Message-ID: <475043.c4236786547@nixpkgs.nixlore.dev>
In-Reply-To: <475043@nixpkgs.nixlore.dev>
References: <475043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475043#issuecomment-4236786547
X-GitHub-Login: raingloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be no `package` parameter for `services.scanservjs`, could that be added to the PR?

Also, how would I test this PR without rebuilding lots of packages?  The [Mesa example](https://wiki.nixos.org/wiki/Nixpkgs/Reviewing_changes#:~:text=mesa%20updates%2Fchanges) doesn't work due to the aforementioned issue.
