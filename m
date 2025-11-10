From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 66 -> 67
Date: Mon, 10 Nov 2025 14:28:11 +0000
Message-ID: <460346.c3512021872@nixpkgs.nixlore.dev>
In-Reply-To: <460346@nixpkgs.nixlore.dev>
References: <460346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460346#issuecomment-3512021872
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-update` is already capable of automatically updating it without this help

The main point of adding it is that @r-ryantm will pick it up. Version 67 came out two months ago, so if it had the updateScript before, this would have received an automated update PR.

I can't say anything about the general gnome extensions update workflow, but I don't see anything special about gsconnect that would make it unsuitable for the normal r-ryantm process (in particular because gsconnect supports multiple Gnome versions at the same time).
