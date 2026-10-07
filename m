From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: 1.5.323 -> 1.5.324
Date: Wed, 07 Oct 2026 16:39:32 +0000
Message-ID: <570100.c6042411059@nixpkgs.nixlore.dev>
In-Reply-To: <570100@nixpkgs.nixlore.dev>
References: <570100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570100#issuecomment-6042411059
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: the version-add part of the fix (#570254) was superseded by #563790, which merged independently and added Boost 1.92.0 to nixpkgs — but that alone doesn't change the default boost, so this failure isn't fixed yet. The remaining piece (bumping the default boost to 1.92, which is what actually fixes \`openroad\`/\`librelane\`) is now tracked in #571409.
