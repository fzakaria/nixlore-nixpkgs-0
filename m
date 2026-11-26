From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Thu, 26 Nov 2026 12:36:06 +0000
Message-ID: <538524.c7192213773@nixpkgs.nixlore.dev>
In-Reply-To: <538524@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#issuecomment-7192213773
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Third CI issue fixed and pushed as 5bc97759a119: the eval gate aborts on any evaluation warning, and `__structuredAttrs = true` is now flagged as redundant (buildPythonApplication sets it implicitly) — dropped the line. Local eval of `nanobot` and `oauth-cli-kit` is warning-free, builds re-verified green.
