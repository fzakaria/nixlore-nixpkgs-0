From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.anyio
Date: Wed, 07 Oct 2026 09:28:51 +0000
Message-ID: <570271.c6035065915@nixpkgs.nixlore.dev>
In-Reply-To: <570271@nixpkgs.nixlore.dev>
References: <570271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570271#issuecomment-6035065915
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be fixed with 20f328cd6386a6a1efb410c81fa764eb6d3d73d0, which is currently in staging. I bundled that with the 3.13/3.14 bumps.

While we have older interpreters I would recommend always sticking with the currently maintained package sets. The older ones are not built by hydra and tend to break regularly.
