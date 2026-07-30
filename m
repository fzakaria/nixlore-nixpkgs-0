From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgconf-unwrapped: disable auto-updates
Date: Thu, 30 Jul 2026 06:49:38 +0000
Message-ID: <545802.c5127589047@nixpkgs.nixlore.dev>
In-Reply-To: <545802@nixpkgs.nixlore.dev>
References: <545802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545802#issuecomment-5127589047
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would work for the time being, but if/when the package is migrated to use `fetchFromGitHub` (as it probably should be), I believe the update bot would begin to use that data to do updates again.
