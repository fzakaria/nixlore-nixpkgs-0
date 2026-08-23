From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: enforce that at least one monospace font exists
Date: Sun, 23 Aug 2026 09:01:49 +0000
Message-ID: <555476.c5385193491@nixpkgs.nixlore.dev>
In-Reply-To: <555476@nixpkgs.nixlore.dev>
References: <555476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555476#issuecomment-5385193491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How? At least the default freetype renderer uses fc-match monospace which returned garbage on my headless machine. I am not sure if that is the result of a totally crooked fontconfig or just a result of that being the only font available for some reason I did not dig deeper. Maybe the pango renderer can fallback to the kernel inbuilt font, not sure.
