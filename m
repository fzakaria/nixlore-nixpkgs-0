From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.20.3 -> 0.21.0
Date: Wed, 25 Feb 2026 17:53:38 +0000
Message-ID: <493993.c3960980283@nixpkgs.nixlore.dev>
In-Reply-To: <493993@nixpkgs.nixlore.dev>
References: <493993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493993#issuecomment-3960980283
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we build the web assets from source instead of downloading a CI artifact? I added the yarn stuff needed for that here: https://github.com/NixOS/nixpkgs/compare/master...nekowinston:nixpkgs:gts-0.21.0
I've diffed the file trees in `$out/share/gotosocial/web` and all the files should be there.
