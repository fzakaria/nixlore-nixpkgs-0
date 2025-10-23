From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Thu, 23 Oct 2025 09:36:42 +0000
Message-ID: <453948.c3435984336@nixpkgs.nixlore.dev>
In-Reply-To: <453948@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#issuecomment-3435984336
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status: @emilazy is hacking on the ast-grep script I used for the initial changes to see whether we can make this more automated and less manual - and then scale this to tons of other packages that are not in by-name *yet*, but need the same treatment eventually.
