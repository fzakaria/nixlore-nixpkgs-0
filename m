From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexusrpc: 1.5.0 -> 1.6.0
Date: Tue, 08 Dec 2026 01:33:37 +0000
Message-ID: <595337.c7502074698@nixpkgs.nixlore.dev>
In-Reply-To: <595337@nixpkgs.nixlore.dev>
References: <595337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595337#issuecomment-7502074698
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda The entire time I've been maintaining these packages - the bumps have always gone in tandem. It looks like Temporal made an exception for an experimental future here: https://github.com/temporalio/sdk-python/commit/2e5c20c5b985e5e6dde19cd3cc2153e8cf6ac1ec.

Now fixed and gated with a CI test in https://github.com/NixOS/nixpkgs/pull/599045.
