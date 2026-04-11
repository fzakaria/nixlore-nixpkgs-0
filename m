From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gccrs, gcobol, ga68: improve support and package
Date: Sat, 11 Apr 2026 10:54:47 +0000
Message-ID: <507407.c4229302076@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407#issuecomment-4229302076
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIth regards to the nixpkgs-vet failures in the CI, should I really enable `sturcturedAttrs = true`? I wouldn't want to feature creep and enable it for all gcc, forcing an entire staging rebuild, but nor does an override in `all-packages.nix` just to enable structuredAttrs__, which would require an overrideAttrs, which is discouraged. So, I don't really think it's feasible for me to fix these things.
