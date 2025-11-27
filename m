From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.splinter: fix build with lxml 6
Date: Thu, 27 Nov 2025 20:41:01 +0000
Message-ID: <465719.c3587226485@nixpkgs.nixlore.dev>
In-Reply-To: <465719@nixpkgs.nixlore.dev>
References: <465719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465719#issuecomment-3587226485
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially I thought the latest unstable commit would fix the tests that are currently failing, but it seems upstream just restructured how they run tests for different drivers (they introduced a `--browser` flag). I need to give this some more thought.
