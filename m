From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] practrand: init at 0.96
Date: Wed, 22 Jul 2026 16:11:47 +0000
Message-ID: <544318.c5048566202@nixpkgs.nixlore.dev>
In-Reply-To: <544318@nixpkgs.nixlore.dev>
References: <544318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544318#issuecomment-5048566202
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would restricting the package to x86 platforms for now be acceptable? I can change `meta.platforms` to `lib.intersectLists lib.platforms.unix lib.platforms.x86` and report the portability issue upstream.
