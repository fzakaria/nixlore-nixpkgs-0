From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fortify-headers: 1.1 -> 3.0.1
Date: Wed, 18 Feb 2026 22:06:16 +0000
Message-ID: <491567.c3923460818@nixpkgs.nixlore.dev>
In-Reply-To: <491567@nixpkgs.nixlore.dev>
References: <491567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491567#issuecomment-3923460818
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will probably need some updates to `tests.hardeningFlags` which is expecting musl systems to still only be supporting `FORTIFY_SOURCE=1`. This appears to now implement `FORTIFY_SOURCE=3`.
