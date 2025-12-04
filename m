From: "AllanBlanchard" <AllanBlanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 20:36:39 +0000
Message-ID: <467858.c3614227326@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3614227326
X-GitHub-Login: AllanBlanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit perplex about the findlib aspect. The Frama-C CI is based on Nix. Plug-ins like lannotate are also built using Nix, and we do not have anything special related to the findlib directory.

(Note: I am not *at all* an expert of Nix)
