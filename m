From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lmstudio
Date: Wed, 25 Mar 2026 15:58:32 +0000
Message-ID: <503315.c4127776516@nixpkgs.nixlore.dev>
In-Reply-To: <503315@nixpkgs.nixlore.dev>
References: <503315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503315#issuecomment-4127776516
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 thanks for the report!

So, I don't have access to a Mac to test this, but searching around suggests that we shouldn't be using `--deep` anyways, and maybe instead signing from the inside out? It's an ecosystem I'm not familiar with, so I'm sorry I can't be more help--I'm happy to take patches though.

Sorry for the inconvenience :(
