From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cliff: use unversioned cmd2
Date: Sun, 15 Nov 2026 13:52:21 +0000
Message-ID: <588344.rc4578658744@nixpkgs.nixlore.dev>
In-Reply-To: <588344.rc4577746297@nixpkgs.nixlore.dev>
References: <588344@nixpkgs.nixlore.dev> <588344.rc4577746297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588344#discussion_r4578658744
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -174,6 +174,7 @@ mapAliases {
>    cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
>    claripy = throw "'claripy' has been merged into 'angr'"; # Added 2026-09-27
>    class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
> +  cmd2_4 = cmd2; # added 2026-11-14

some people have copy/pasted the cmd2 package making me the maintainer of derivations I haven't contributed/agreed to. There should be one cmd2 package. This PR is a step in the good direction. Dont hesitate to replace me as maintainer as I dont use the library anymore.
