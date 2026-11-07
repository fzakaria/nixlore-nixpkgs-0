From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Sat, 07 Nov 2026 14:25:05 +0000
Message-ID: <570550.c6708150304@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6708150304
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that was a mistake. unfortunately, we somehow ended up with our default openssl being a non-lts, and afaik only realized during the 26.05 release cycle. we downgraded unstable to 3.5 once we noticed (https://github.com/NixOS/nixpkgs/pull/564262), but unfortunately that's too large a change to make on stable. if there are security fixes released, we'll backport them from the appropriate 3.5.x or 4.1.x branch for the next two months, and in the future we'll stick to the lts releases as our defaults.
