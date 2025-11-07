From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Fri, 07 Nov 2025 19:24:50 +0000
Message-ID: <458599.c3504463453@nixpkgs.nixlore.dev>
In-Reply-To: <458599@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#issuecomment-3504463453
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems fine, though I must say that I don't find it much more compelling than using GHC given that the origin of mhs is just a generated C file. Without being able to build packages using mhs, this doesn't really move anything forward, though we can develop this in the future.

W.r.t. bootstrapping, using hugs would be much more interesting and as far as I know, @AlexandreTunstall has worked on that already.
