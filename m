From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: fix libxcb not being in propagatedBuildInputs
Date: Wed, 06 Aug 2025 06:51:51 +0000
Message-ID: <431322.c3157620768@nixpkgs.nixlore.dev>
In-Reply-To: <431322@nixpkgs.nixlore.dev>
References: <431322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431322#issuecomment-3157620768
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it actually correct for libx11 to propagate libxcb? i.e., do all users of libx11 also need libxcb, always? If not, the right thing to do is to add the missing libxcb dependency in the places that need it.
