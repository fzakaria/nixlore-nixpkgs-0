From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.27.0 -> 0.28.0
Date: Thu, 11 Dec 2025 01:47:07 +0000
Message-ID: <460194.c3639684392@nixpkgs.nixlore.dev>
In-Reply-To: <460194@nixpkgs.nixlore.dev>
References: <460194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460194#issuecomment-3639684392
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It runs tar when user runs `karakeep dump`, which should only happen after build and install? This is not during build from what I understand.

Yeah, so it would be better to substitute it because otherwise tar is picked up from the environment.
