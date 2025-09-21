From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6479 -> 6670
Date: Sun, 21 Sep 2025 21:47:29 +0000
Message-ID: <445014.c3316283754@nixpkgs.nixlore.dev>
In-Reply-To: <445014@nixpkgs.nixlore.dev>
References: <445014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445014#issuecomment-3316283754
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the "proper" solution would be introducing a new system feature for whatever the flags needed for RoCm builds so that builders that don't report support for it are not picked up for builds...

but in practice, I'll just switch my builders to a modern model instead. Sorry for the noise.
