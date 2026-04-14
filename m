From: "dirkvdb" <dirkvdb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Tue, 14 Apr 2026 06:41:03 +0000
Message-ID: <507531.c4241759007@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4241759007
X-GitHub-Login: dirkvdb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Be careful when fixing the build by disabling the tests. After doing so my default fish shell no longer launched so I could no longer start terminals leaving my system in a crippled state. I had to launch a zsh shell through vscode to rollback.
