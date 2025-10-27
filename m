From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onscripter-en: reinit at 2025-06-08
Date: Mon, 27 Oct 2025 17:53:29 +0000
Message-ID: <456025.c3452600749@nixpkgs.nixlore.dev>
In-Reply-To: <456025@nixpkgs.nixlore.dev>
References: <456025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456025#issuecomment-3452600749
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vice versa: maintainer addition must precede the new content (if you `git checkout HEAD~` and try to evaluate `pkgs.onscripter-en`, Nix'll fail because your maintainer entry didn't exist in that commit)
