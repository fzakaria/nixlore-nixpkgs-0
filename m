From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Sun, 11 Oct 2026 05:12:55 +0000
Message-ID: <545524.c6105731099@nixpkgs.nixlore.dev>
In-Reply-To: <545524@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524#issuecomment-6105731099
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I currently maintain the community nix package for Mindwtr at https://github.com/TheRealGramdalf/mindwtr-flake, which is currently listed in the docs: https://docs.mindwtr.app/developers/developer-guide#all-platforms

Are you still planning to eventually merge this? I was going to do so myself once the bun hooks drop, and keep it as a flake until then. 

Side note: the long build process would be much quicker if you `bun install --filter`d, since the current approach installs dependencies for all outputs (ios, android, web, and sync) instead of just the desktop app
