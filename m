From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] various: migrate some packages to finalAttrs
Date: Tue, 20 Oct 2026 18:26:55 +0000
Message-ID: <576368.c6298130166@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368#issuecomment-6298130166
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is better to make these pname variables in src hardcoded strings, finalAttrs for pname is mostly useful in installing docs, otherwise it means that anyone who wants to set a custom pname for an overridden/customized package will accidentally break src.
