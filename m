From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.23.0 -> 0.25.0
Date: Wed, 27 Aug 2025 18:43:49 +0000
Message-ID: <437598.c3229350414@nixpkgs.nixlore.dev>
In-Reply-To: <437598@nixpkgs.nixlore.dev>
References: <437598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437598#issuecomment-3229350414
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what's the real world benefit of running the tests if we have to continuously keep skipping some of them (and that being the default behavior as soon as we see a test fail). Might as well just switch `doCheck = false` for such a fast moving target.
