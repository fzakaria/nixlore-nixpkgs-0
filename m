From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Fri, 26 Dec 2025 11:50:24 +0000
Message-ID: <473403.c3692757650@nixpkgs.nixlore.dev>
In-Reply-To: <473403@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#issuecomment-3692757650
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be quite sad to see a cycle with completely broken musl.  We can apply this to staging-next with conditionally-applied gnumake patches once the tarballs are uploaded.

(If the cycle had been started with the make patches, and then the tarballs were updated once uploaded, this would have been completely avoidable without the need for any conditionals or anything else requiring further cleanup on staging...)
