From: "bkaney" <bkaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 03:55:22 +0000
Message-ID: <532525.c4725743489@nixpkgs.nixlore.dev>
In-Reply-To: <532525@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#issuecomment-4725743489
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

✓ I've pushed formatting fixes to the PR branch:

- **Commit**: dcc27a3733277b9844f8aee06e83b9da96bea075
- **Changes**:
  1. Formatted `cargoBuildFlags` and `cargoTestFlags` as multi-line arrays (nixfmt style)
  2. Changed `maintainers = with maintainers; [ ];` to `maintainers = [ ];`

These changes should resolve the treefmt and nixpkgs-vet check failures. The CI should automatically re-run the checks now.
