From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: use electron_36
Date: Wed, 17 Sep 2025 17:43:50 +0000
Message-ID: <442657.c3303987903@nixpkgs.nixlore.dev>
In-Reply-To: <442657@nixpkgs.nixlore.dev>
References: <442657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442657#issuecomment-3303987903
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer A, but if B makes your life easier then that's okay with me as well. Would it be possible to skip bumping the package and just bump the electron bin version it uses? Then we wouldn't have to mark insecure but wouldn't risk breaking changes for joplin users either.
