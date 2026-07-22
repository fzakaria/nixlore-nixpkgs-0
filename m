From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: rename derivation; remove rec; add version; reorganize
Date: Wed, 22 Jul 2026 19:03:32 +0000
Message-ID: <544574.c5050278142@nixpkgs.nixlore.dev>
In-Reply-To: <544574@nixpkgs.nixlore.dev>
References: <544574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544574#issuecomment-5050278142
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're doing cleanup, we should consider doing `__structuredAttrs = true` and `strictDeps = true`.  I believe both are required for new packages nowadays?
