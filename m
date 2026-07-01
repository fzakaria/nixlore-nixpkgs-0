From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Wed, 01 Jul 2026 20:54:17 +0000
Message-ID: <537536.c4859957101@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#issuecomment-4859957101
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it. It uses fetchproject and the builder swaps the source.

I have an idea.

BTW I initially opened this PR to offload the build into a Github Action because it's very heavy to build locally.
