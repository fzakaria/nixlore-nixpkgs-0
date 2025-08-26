From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add better ways of handling/changing `nix` implementations
Date: Tue, 26 Aug 2025 07:36:53 +0000
Message-ID: <436936.c3222987787@nixpkgs.nixlore.dev>
In-Reply-To: <436936@nixpkgs.nixlore.dev>
References: <436936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436936#issuecomment-3222987787
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixForLinking` got replaced by `nixComponents`. The ABI today is already very different so there is no point in trying to find an abstraction as there is no project that is compatible with both Lix/Nix. Instead we we have different projects that explicitly link to one or the other.
