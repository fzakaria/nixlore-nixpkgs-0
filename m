From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvmetcfg: 0.1.0 -> 0.2.0
Date: Wed, 21 May 2025 18:39:53 +0000
Message-ID: <408246.c2898892257@nixpkgs.nixlore.dev>
In-Reply-To: <408246@nixpkgs.nixlore.dev>
References: <408246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408246#issuecomment-2898892257
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @NickCao, I think adding a minimal test using tcp might be worthwhile to ensure the kernel config and such stay working.

Not sure there is much gain in directly importing more.

However if a NixOS Module gets written, there is obviously also more worth testing.
