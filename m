From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sun, 11 Oct 2026 09:35:17 +0000
Message-ID: <554503.r5482773020@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#pullrequestreview-5482773020
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine from .NET side.

For a comment on the self-contained flag: that flag is mostly intended for usage outside of nixpkgs, and I think most in-tree nixpkgs pkgs should be a framework-dependent build, to save on space.

However, it makes sense to have some exceptions, in cases like here, where a game may benefit from AOT enabled (which requires self-contained build).

Reviewed-by: mdarocha <mdarocha@users.noreply.github.com>
