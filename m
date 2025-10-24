From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: reindex VectorChord indexes on update
Date: Fri, 24 Oct 2025 18:21:10 +0000
Message-ID: <455315.c3444360448@nixpkgs.nixlore.dev>
In-Reply-To: <455315@nixpkgs.nixlore.dev>
References: <455315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455315#issuecomment-3444360448
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the check to skip the reindex if `:vchord_version_before` is an empty string
