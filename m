From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix building with gcc.arch alderlake
Date: Sat, 06 Sep 2025 02:44:31 +0000
Message-ID: <440281.c3260240281@nixpkgs.nixlore.dev>
In-Reply-To: <440281@nixpkgs.nixlore.dev>
References: <440281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440281#issuecomment-3260240281
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pleune This PR only fixes vectorchord, not pgvecto.rs. You'll have to set `services.immich.database.enableVectors = false` if you want to disable the latter. See https://nixos.org/manual/nixos/unstable/#module-services-immich-vectorchord-migration.
