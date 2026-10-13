From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add deprecation warnings for aliases
Date: Tue, 13 Oct 2026 22:53:38 +0000
Message-ID: <556669.c6156918732@nixpkgs.nixlore.dev>
In-Reply-To: <556669@nixpkgs.nixlore.dev>
References: <556669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556669#issuecomment-6156918732
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks the channel because nix-index still looks into coqPackages, but it has now become an alias and `allowAliases = false` prevents it from finding it.

https://github.com/search?q=repo%3Anix-community%2Fnix-index+coqPackages&type=code
