From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Wed, 07 Jan 2026 10:36:22 +0000
Message-ID: <470709.c3718262560@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3718262560
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this would help? https://nixos.org/manual/nixpkgs/stable/#var-stdenv-checkFlags says the following:

`A list of strings passed as additional flags to make. Like makeFlags and makeFlagsArray, but only used by the check phase. Unlike with buildFlags, the checkTarget is automatically added to the make invocation in addition to any checkFlags specified.`

We don't use `make` in the project.
