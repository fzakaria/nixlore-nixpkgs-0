From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litestream: 0.5.11 -> 0.5.15, add konradmalik as maintainer
Date: Fri, 24 Jul 2026 14:05:56 +0000
Message-ID: <545223.c5070726229@nixpkgs.nixlore.dev>
In-Reply-To: <545223@nixpkgs.nixlore.dev>
References: <545223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545223#issuecomment-5070726229
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, darwin fails because of the sandbox. Passed locally cause I have `sandbox = false`.
Added `__darwinAllowLocalNetworking` which should fix it
