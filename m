From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql16Packages.pgvecto-rs with gcc.arch set
Date: Wed, 13 Aug 2025 09:46:13 +0000
Message-ID: <433251.c3183039507@nixpkgs.nixlore.dev>
In-Reply-To: <433251@nixpkgs.nixlore.dev>
References: <433251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433251#issuecomment-3183039507
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your issue. Seems like it's a problem upstream, so I'm unsure if we can fix it here.
Can I ask you for two things?
- the nix code you're using to build the derivation
- can you try building vectorchord instead? We will migrate Immich to that very soon
