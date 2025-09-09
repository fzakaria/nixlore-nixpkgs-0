From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Tue, 09 Sep 2025 07:47:10 +0000
Message-ID: <441173.c3269361193@nixpkgs.nixlore.dev>
In-Reply-To: <441173@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#issuecomment-3269361193
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoHash doesn't seem to be stable now. I get 3 different hashes at 3 different times. I suspect that cargo edit isn't deterministic and can lock different downstream crate versions dependent on the time they are fetched.

I'm not sure if the same problem exits with my earlier approach.
