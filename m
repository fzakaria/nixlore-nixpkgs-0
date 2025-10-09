From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: using withPlugins fails update on new caddy version
Date: Thu, 09 Oct 2025 13:47:06 +0000
Message-ID: <450289.c3385967343@nixpkgs.nixlore.dev>
In-Reply-To: <450289@nixpkgs.nixlore.dev>
References: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289#issuecomment-3385967343
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not a bug, you are meant to update the hash every time

the hash is there to ensure the caddy plugin build input generated from xcaddy stay the same across version bumps so that we can have a "pure" caddy output with plugins bundled in
