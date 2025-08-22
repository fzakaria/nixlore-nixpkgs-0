From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] postgresqlPackages.pgvecto-rs: fix build with rust 1.89
Date: Fri, 22 Aug 2025 18:34:46 +0000
Message-ID: <435945.c3215265371@nixpkgs.nixlore.dev>
In-Reply-To: <435945@nixpkgs.nixlore.dev>
References: <435945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435945#issuecomment-3215265371
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther No, not that I can see. The upstream project seems to be "abandoned", the last commit has been 6 months ago.
Either way, we're running a version behind due to Immich (we have 0.3.0, latest is 0.4.0). Doesn't seem to be fixed on the main branch either.

EDIT: also, upstream builds with a specific (and old) version of nightly rust: https://github.com/tensorchord/pgvecto.rs/blob/v0.4.0/rust-toolchain.toml
