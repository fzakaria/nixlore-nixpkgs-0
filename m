From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.jedi-language-server: relax jedi dependency constraint
Date: Fri, 22 May 2026 21:32:37 +0000
Message-ID: <523148.c4522838616@nixpkgs.nixlore.dev>
In-Reply-To: <523148@nixpkgs.nixlore.dev>
References: <523148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523148#issuecomment-4522838616
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! 🌟

Please note that there is an existing PR that resolves this issue: https://github.com/NixOS/nixpkgs/pull/522705.

Also note that `pythonRelaxDepsHook` is added automatically if `pythonRelaxDeps` evaluates to a non-empty list, so it doesn't need to be added manually.
