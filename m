From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: Do not use dontCargoUseSystemLibs.
Date: Mon, 09 Nov 2026 03:39:55 +0000
Message-ID: <585225.c6731663081@nixpkgs.nixlore.dev>
In-Reply-To: <585225@nixpkgs.nixlore.dev>
References: <585225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585225#issuecomment-6731663081
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems reasonable in principle. i wonder if we should have the setup hook only set variables if they're unset in the environment so that you can use `env.` to set these? this is certainly a bit opaque.
