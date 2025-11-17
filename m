From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pysdl2
Date: Mon, 17 Nov 2025 02:41:30 +0000
Message-ID: <462286.c3539725427@nixpkgs.nixlore.dev>
In-Reply-To: <462286@nixpkgs.nixlore.dev>
References: <462286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462286#issuecomment-3539725427
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have been caused by [the `sdl3` update](https://github.com/NixOS/nixpkgs/commit/51637f7c3980a202805e2f42327e210a47b39dfa) in #457099.
