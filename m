From: "pope" <pope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Sat, 13 Jun 2026 22:12:44 +0000
Message-ID: <526033.c4699946851@nixpkgs.nixlore.dev>
In-Reply-To: <526033@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#issuecomment-4699946851
X-GitHub-Login: pope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for a drive-by comment, but if we just need glibc, could that be added to the $PATH instead of the whole store? 

I have an intuition that giving it /nix/store and letting it find random things could also be a source of bugs/unexpected behavior (like having an expected version of something in my real $PATH, but agy picks some random path. Though I could very well not be grokking how it all comes together.

 Also, how can I reproduce the bug to help validate the bug is fixed?
