From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: svt-av1
Date: Wed, 27 Aug 2025 14:40:22 +0000
Message-ID: <437500.c3228485125@nixpkgs.nixlore.dev>
In-Reply-To: <437500@nixpkgs.nixlore.dev>
References: <437500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437500#issuecomment-3228485125
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`full_index=1` only works on github, not gitlab. The patch just needs to use `fetchpatch` not `fetchpatch2`.
