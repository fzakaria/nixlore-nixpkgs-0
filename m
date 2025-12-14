From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix handling of fallback URLs
Date: Sun, 14 Dec 2025 16:45:22 +0000
Message-ID: <470643.c3651634572@nixpkgs.nixlore.dev>
In-Reply-To: <470643@nixpkgs.nixlore.dev>
References: <470643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470643#issuecomment-3651634572
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing (one of) the leftover of PR #464475!

Could we add a test case to guard the use of `urls` and catch future failures? It could be something like `{ urls = [ "https://example.com/source" "<actual URL>" ]; }`
