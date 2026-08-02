From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Sun, 02 Aug 2026 21:51:41 +0000
Message-ID: <547607.r4839791196@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#pullrequestreview-4839791196
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`rec` pattern is obsolete in pkgs definitions. The `finalAttrs` pattern is preferred, as it allows attribute overriding.

example:

`buildNpmPackage (finalAttrs: {`
`tag = "v${finalAttrs.version}";`
