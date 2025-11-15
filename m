From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] elmPackages: migrate easily doable packages from internal nodePackages
Date: Sat, 15 Nov 2025 07:53:32 +0000
Message-ID: <461751.c3536176506@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751#issuecomment-3536176506
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks great. This is a bit of gray zone in terms of number of commits but having commit per package makes sense to me.

I prefer one big PR for things like this, makes merge conflicts basically nonexistant. I've done this for the main nodePackages set and they were hell doing packages one at a time, so I switched to doing it in batches. Plus it's the same thing over and over, if you really want to you could go through the rest of the commits individually.

As an aside, thoughts on dropping the other non-migrated packages? create-elm-app has no package-lock.json and elm-pages uses elm-codegen which I can't figure out how to get to work with the nix sandbox.
