From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql16Packages.pgvecto-rs with gcc.arch set
Date: Tue, 02 Sep 2025 11:08:33 +0000
Message-ID: <433251.c3244864261@nixpkgs.nixlore.dev>
In-Reply-To: <433251@nixpkgs.nixlore.dev>
References: <433251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433251#issuecomment-3244864261
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pleune Vectorchord 0.5.1 has fixed this issue: https://github.com/tensorchord/VectorChord/releases/tag/0.5.1
It is already possible to use Immich with Vectorchord in NixOS unstable (25.11).
There's already a PR to update vectorchord in nixpkgs, but we're dependent on Immich supporting the new version: https://github.com/NixOS/nixpkgs/pull/436031
