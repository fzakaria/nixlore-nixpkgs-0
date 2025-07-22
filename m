From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: livebook
Date: Tue, 22 Jul 2025 11:32:17 +0000
Message-ID: <427329.c3102329662@nixpkgs.nixlore.dev>
In-Reply-To: <427329@nixpkgs.nixlore.dev>
References: <427329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427329#issuecomment-3102329662
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm bisecting to try to find the commit that broke livebook (it wasn't the version bump last month).  This is going to take a while because there's a bunch of commits between the last good build and the present where hydra didn't build much.
