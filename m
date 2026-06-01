From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tango-icon-theme: enable strictDeps and structuredAttrs, use SRI hash
Date: Mon, 01 Jun 2026 19:44:44 +0000
Message-ID: <526292.c4595912056@nixpkgs.nixlore.dev>
In-Reply-To: <526292@nixpkgs.nixlore.dev>
References: <526292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526292#issuecomment-4595912056
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package installs svg icons, and `librsvg` provides a gdk-pixbuf loader for svg icons. That's the reason it is in `buildInputs`. Moving `librsvg` to `nativeBuildInputs` ignores the loader.
