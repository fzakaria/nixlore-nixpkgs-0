From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Tue, 23 Sep 2025 04:17:01 +0000
Message-ID: <442479.c3322355090@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3322355090
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh bash.

@gammieduncan thank you for diving into this! Would you mind restricting changes to just what you did for the CUDA setup hook for a short-term fix? Otherwise I fear we’re looking at enough rebuilds to need to target staging and a whole mess of other improvements to be made which will take ages to get approval for.
