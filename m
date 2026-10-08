From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/radarr: add local PostgreSQL provisioning
Date: Thu, 08 Oct 2026 20:43:49 +0000
Message-ID: <542534.c6068698035@nixpkgs.nixlore.dev>
In-Reply-To: <542534@nixpkgs.nixlore.dev>
References: <542534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542534#issuecomment-6068698035
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanloutre, could you review the opt-in local PostgreSQL provisioning and shared Servarr helper? You are listed among Radarr's package maintainers.

At current head `dad8b4578b6d8cbd63757efd993402d71a93928c`, the required nixpkgs check passes and the explicitly selected x86_64 `nixosTests.radarr` passes in [run 36113753417](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113753417). The test checks database ownership, application schema, absence of SQLite databases and persistence after restart. SQLite remains the default, and Radarr retains its migrations.

This is the shared-helper producer for the Sonarr and Prowlarr follow-ups, so I am seeking review here before those dependent proposals land.

Disclosure: this review request was prepared with OpenCode / GPT-6.1 Sol (xhigh).
