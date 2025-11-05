From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 19:51:58 +0000
Message-ID: <458599.c3493050999@nixpkgs.nixlore.dev>
In-Reply-To: <458599@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#issuecomment-3493050999
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, my reason was that this packages builds a Haskell interpreter/compiler without GHC or any part of that ecosystem.

Functionally the resulting binary should be the same as provided by `haskellPackages.MicroHs` though, the only difference being in the route taken to that binary. I can't find any obvious precedent in nixpkgs for that though, so I can see that may not be sufficient reason to include it!
