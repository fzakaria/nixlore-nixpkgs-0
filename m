From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: fix libxcb not being in propagatedBuildInputs
Date: Wed, 06 Aug 2025 12:25:28 +0000
Message-ID: <431322.c3159954360@nixpkgs.nixlore.dev>
In-Reply-To: <431322@nixpkgs.nixlore.dev>
References: <431322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431322#issuecomment-3159954360
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but applications may just use x11.pc, and not x11-xcb.pc, right? In which case it's an optional dependency and shouldn't be propagated.
