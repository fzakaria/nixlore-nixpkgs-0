From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snouty: add work-around to hardcoded Debian cross toolchain name
Date: Fri, 31 Jul 2026 08:35:20 +0000
Message-ID: <540824.c5140968813@nixpkgs.nixlore.dev>
In-Reply-To: <540824@nixpkgs.nixlore.dev>
References: <540824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540824#issuecomment-5140968813
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some important security updates for podman in nix are blocked on this.

Are you sure? None of the dependencies in the only open PR updating podman (#536860) seems to pull in snouty. Moreover, snouty doesn't have any dependents either.
