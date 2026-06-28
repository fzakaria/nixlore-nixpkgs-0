From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: require big-parallel system feature
Date: Sun, 28 Jun 2026 11:06:24 +0000
Message-ID: <536144.c4825892067@nixpkgs.nixlore.dev>
In-Reply-To: <536144@nixpkgs.nixlore.dev>
References: <536144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536144#issuecomment-4825892067
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh interesting, and makes sense. >2h is a lot, and somehow slower than my laptop. And looking at the graphs, we seem to have the big-parallel capacity, so lets do this.

The default build slot is 2 cores wide on an otherwise busy system. The big-parallel slot is more like 20 cores on a less busy system.
