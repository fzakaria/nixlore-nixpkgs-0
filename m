From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 3.12.2 -> 3.13.0
Date: Sun, 16 Aug 2026 02:17:03 +0000
Message-ID: <553020.c5305298914@nixpkgs.nixlore.dev>
In-Reply-To: <553020@nixpkgs.nixlore.dev>
References: <553020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553020#issuecomment-5305298914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same failed in master https://hydra.nixos.org/job/nixos/unstable/nixpkgs.tuliprox.x86_64-linux https://hydra.nixos.org/job/nixos/unstable/nixpkgs.webdev.x86_64-linux https://hydra.nixos.org/job/nixos/unstable/nixpkgs.dart_frog_cli.x86_64-linux https://hydra.nixos.org/job/nixos/unstable/nixpkgs.jaspr_cli.x86_64-linux Most of the issues are related to `buildDartApplication`, but they weren't caused by the PR changes.
