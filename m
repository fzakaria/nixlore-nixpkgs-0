From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: make dependency on lynx optional
Date: Sat, 07 Feb 2026 22:10:27 +0000
Message-ID: <486522.c3865616163@nixpkgs.nixlore.dev>
In-Reply-To: <486522@nixpkgs.nixlore.dev>
References: <486522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486522#issuecomment-3865616163
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the `perl5Packages.libapreq2` is just missing grep, which seems unrelated. the `mod_tile` package seems to not use lynx either (judging from a grep over its source)
