From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preflight: init at 1.2.0
Date: Thu, 11 Jun 2026 00:20:36 +0000
Message-ID: <522441.c4675959838@nixpkgs.nixlore.dev>
In-Reply-To: <522441@nixpkgs.nixlore.dev>
References: <522441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522441#issuecomment-4675959838
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can confirm that with `separateDebugInfo` set to false `wrapGAppsHook3` now works properly. 

As for why this doesn't cause an issue for other prusa-slicer derivatives, it seems like the hook just happens to run on the non-debug outputs first? Not clear how this ordering happens.
