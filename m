From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: `runc` container runtime is forced as a dependency
Date: Mon, 15 Sep 2025 22:27:54 +0000
Message-ID: <443274.c3294189035@nixpkgs.nixlore.dev>
In-Reply-To: <443274@nixpkgs.nixlore.dev>
References: <443274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443274#issuecomment-3294189035
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Thanks for the pointer. I suspected there to be a PR somewhere, but my GH-foo failed me. It also explains why it is there.

I still find the solution flawed: akin to `extraPackages`, `extraRuntimes` should probably be its own config option.

(NB: I'd also question the default in the package itself, but this is probably another can of worms).
