From: "crumblingMizzle" <crumblingMizzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Mon, 03 Aug 2026 22:39:05 +0000
Message-ID: <544392.c5172495873@nixpkgs.nixlore.dev>
In-Reply-To: <544392@nixpkgs.nixlore.dev>
References: <544392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544392#issuecomment-5172495873
X-GitHub-Login: crumblingMizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I didn't know that was possible!  For now I've just added some additional detail to the comment; there aren't many examples in nixpkgs using `buildPackages.targetPackages` so I'm guessing the environment variable is preferable.
