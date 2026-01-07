From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: taisei
Date: Wed, 07 Jan 2026 17:27:33 +0000
Message-ID: <477573.c3719944431@nixpkgs.nixlore.dev>
In-Reply-To: <477573@nixpkgs.nixlore.dev>
References: <477573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477573#issuecomment-3719944431
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to a bug in `meson` `1.9.1`, see https://github.com/mesonbuild/meson/issues/15097.

It should be fixed once https://github.com/NixOS/nixpkgs/pull/464870 is merged.
