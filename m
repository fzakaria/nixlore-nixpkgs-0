From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.envisage
Date: Wed, 15 Jul 2026 15:20:36 +0000
Message-ID: <542236.c4982262626@nixpkgs.nixlore.dev>
In-Reply-To: <542236@nixpkgs.nixlore.dev>
References: <542236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542236#issuecomment-4982262626
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ModuleNotFoundError: No module named 'pkg_resources'` is due to setuptools update. envisage itself will need to be patched to use alternatives.
