From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: switch from qt5 to qt6
Date: Thu, 11 Sep 2025 16:50:18 +0000
Message-ID: <442070.c3281844594@nixpkgs.nixlore.dev>
In-Reply-To: <442070@nixpkgs.nixlore.dev>
References: <442070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442070#issuecomment-3281844594
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok looks like it worked once I updated my install to latest unstable. ~~I'm not sure how my system `qtsvg` library leaked into the client - it feels like that shouldn't be happening.~~ It looks like it was loading the system breeze theme which was pulling in the versions it was built with. Regardless, this was not a user facing issue.
