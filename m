From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/node/import-npm-lock: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 11:47:37 +0000
Message-ID: <498929.c4106097774@nixpkgs.nixlore.dev>
In-Reply-To: <498929@nixpkgs.nixlore.dev>
References: <498929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498929#issuecomment-4106097774
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not totally generically at least - e.g. for https://github.com/NixOS/nixpkgs/pull/498925 I get ` error: files created by builtins.toFile may not reference derivations, but content references !out!5anzfi0wj1f66bin1xnszyy91zd4686c-python3.13-flake8-7.3.0.drv` if I try to use `toFile`.
