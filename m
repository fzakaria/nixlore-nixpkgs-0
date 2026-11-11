From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Wed, 11 Nov 2026 15:17:38 +0000
Message-ID: <586525.c6799661741@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6799661741
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using something external might not be an option. Because we need to have control over which version of compiler and tools that project is using as it has to move between versions together with things we package in nixpkgs.

Anyway I need to think about this a bit more first. I one one hand really like the idea. On the other I'm not sure what it will cost us long term.
