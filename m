From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [perl-updates] Fix cross compilations of perl and modules required for nixos-container
Date: Mon, 05 Jan 2026 17:23:30 +0000
Message-ID: <452218.c3711377795@nixpkgs.nixlore.dev>
In-Reply-To: <452218@nixpkgs.nixlore.dev>
References: <452218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452218#issuecomment-3711377795
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have a look, thinking so far that this might be side-stepped by patching in `JSON::PP` which is in core already as the PERL_JSON_BACKEND
