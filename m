From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmstudio: no icon
Date: Mon, 05 Jan 2026 03:43:30 +0000
Message-ID: <472916.c3708839386@nixpkgs.nixlore.dev>
In-Reply-To: <472916@nixpkgs.nixlore.dev>
References: <472916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472916#issuecomment-3708839386
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find @auipga !

~~I guess the question I have is...do we want to introduce a dependency on imagemagick (or similar) to do that image generation at install time, or should we try and package the files here?~~

On further reflection, I think it's clearly worth a shot.
