From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: use extendMkDerivation
Date: Mon, 26 Jan 2026 20:14:22 +0000
Message-ID: <483532.rc2729096582@nixpkgs.nixlore.dev>
In-Reply-To: <483532.patch.fe2315d7285c@nixpkgs.nixlore.dev>
References: <483532@nixpkgs.nixlore.dev> <483532.patch.fe2315d7285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483532#discussion_r2729096582
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix

Before this change, users are able to specify `phases`, `buildPhase`, and `preferLocalBuild`. We should not shadow them unintentionally.
