From: "ymelois" <ymelois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ammonite-3.0.2
Date: Mon, 21 Jul 2025 15:55:16 +0000
Message-ID: <426797.c3097336094@nixpkgs.nixlore.dev>
In-Reply-To: <426797@nixpkgs.nixlore.dev>
References: <426797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426797#issuecomment-3097336094
X-GitHub-Login: ymelois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seem to occur after https://github.com/NixOS/nixpkgs/pull/422427 got merged into master. Workaround when using flakes is to pin to the previous commit b2e5044b3e79793df83d01c9983c054cae5ea6ff.
