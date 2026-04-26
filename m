From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: ensure build info pointing to dev outputs is removed
Date: Sun, 26 Apr 2026 07:02:04 +0000
Message-ID: <512074.c4321478891@nixpkgs.nixlore.dev>
In-Reply-To: <512074@nixpkgs.nixlore.dev>
References: <512074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512074#issuecomment-4321478891
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa diff looks great to me, and tests have all succeeded besides `nixosTests.slurm` on `aarch64-linux`:

https://logs.ofborg.org/?key=nixos/nixpkgs.512074&attempt_id=6659e367-d0f3-444d-8ece-38d61dfac435
