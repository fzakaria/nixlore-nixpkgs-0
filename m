From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Tue, 28 Oct 2025 17:13:20 +0000
Message-ID: <455994.c3457586118@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#issuecomment-3457586118
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can confirm that it's a nixpkgs-review issue. The issue is gone after applying changes similar to Mic92/nixpkgs-review#384 (but specify `mkShell { packages = [ env ]; }` instead of `mkShell { packages = env; }` and turn off the Python checks.)
