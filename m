From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Fri, 05 Dec 2025 08:56:42 +0000
Message-ID: <467858.c3615883970@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3615883970
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit perplex about the findlib aspect. The Frama-C CI is based on Nix. Plug-ins like lannotate are also built using Nix, and we do not have anything special related to the findlib directory.

Good to know! The frama-c tool has been present in nixpkgs for quite a long time (see https://github.com/NixOS/nixpkgs/commit/2df1d646c80c771348e73fd3ea359b82940359e2 for its introduction in July 2012). I would not be surprised that the derivation could be completely rewritten to better take into account the current state of the Frama-C build system. Allan (@AllanBlanchard), if some of your colleagues working on Frama-C have the required nix know-how, please let them know that they could also contribute to nixpkgs. Thanks.
