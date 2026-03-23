From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: move env variables into env for structuredAttrs
Date: Mon, 23 Mar 2026 12:28:54 +0000
Message-ID: <502543.c4110260336@nixpkgs.nixlore.dev>
In-Reply-To: <502543@nixpkgs.nixlore.dev>
References: <502543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502543#issuecomment-4110260336
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should it? If `__structuredAttrs` are not enabled, it generally shouldn't matter if the `env` variables are in `env` or not.
