From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: replace fetchFromSavannah with mirror
Date: Tue, 02 Sep 2025 17:52:36 +0000
Message-ID: <437637.c3246280344@nixpkgs.nixlore.dev>
In-Reply-To: <437637@nixpkgs.nixlore.dev>
References: <437637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437637#issuecomment-3246280344
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it intentional that `srcRepo` now defaults to `false` rather than `true`? That is what broke the build.

FWIW, I am unconvinced that avoiding the `autoreconfHook`/`texinfo` dependencies is worth the complexity here. `autoreconfHook` is generally nice, as it avoids relying on outdated blobs from tarballs.
