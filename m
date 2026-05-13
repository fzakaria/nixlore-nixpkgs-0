From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: add pytest to dependencies for cross-compilation
Date: Wed, 13 May 2026 06:06:32 +0000
Message-ID: <519550.c4437862021@nixpkgs.nixlore.dev>
In-Reply-To: <519550@nixpkgs.nixlore.dev>
References: <519550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519550#issuecomment-4437862021
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking as the upstream maintainer, the intention was to be available as a pytest plugin if pytest is installed. Labgrid can be used without the pytest functionality standalone, but I guess it won't hurt to include pytest for the nixos labgrid package.
