From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sonarr: freezes due to issue with SQLite version
Date: Wed, 04 Feb 2026 05:25:04 +0000
Message-ID: <481098.c3845424694@nixpkgs.nixlore.dev>
In-Reply-To: <481098@nixpkgs.nixlore.dev>
References: <481098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481098#issuecomment-3845424694
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (tentatively) seems to be fixed in SQLite 3.51.2, which is now the version used at runtime on the latest nixos-unstable. I'll leave this issue open for now but in my testing Sonarr is now staying functional for much longer than any time it did while the issue was present
