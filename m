From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: build error due to hash mismatch
Date: Sat, 10 Oct 2026 14:08:22 +0000
Message-ID: <571789.c6098333249@nixpkgs.nixlore.dev>
In-Reply-To: <571789@nixpkgs.nixlore.dev>
References: <571789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571789#issuecomment-6098333249
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that authelia still builds without the optional dependencies, would it make sense to actually build with the reduced set?

Seems like it might be slightly awkward with the different platform hashes, but `466M` -> `81M` is nothing to sneeze at ...
