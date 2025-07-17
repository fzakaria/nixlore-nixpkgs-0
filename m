From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Thu, 17 Jul 2025 11:35:14 +0000
Message-ID: <425977.c3083719190@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3083719190
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS seeks to do away entirely with this manner of dynamic linking, hence why it's prohibited.

That's why there are also custom fixes for this already https://github.com/nix-community/nix-ld

> to differentiate your use-case vs. any other use cases of `LD_LIBRARY_PATH`

Ho-ho! It was the intention of original developers! They put three rare dependencies inside the folder so you use it if you need, and I took another 6 in my mod for the full determinism. It's just a mod so I can't make it statically linked myself JUST FOR NIX OS, and no one will ever do it. That's a use-case that would make life on nixos just a little bit easier, but apparently it's not what people need here. Right what I thought. Hope this atrocity will never be popular.
