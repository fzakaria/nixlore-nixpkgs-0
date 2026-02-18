From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: move env variable(s) into env for structuredAttrs (U-Z)
Date: Wed, 18 Feb 2026 08:01:35 +0000
Message-ID: <488526.c3919281300@nixpkgs.nixlore.dev>
In-Reply-To: <488526@nixpkgs.nixlore.dev>
References: <488526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488526#issuecomment-3919281300
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `kubectl`, because `overrideAttrs { env.WHAT = ... }` overrides all of `env`, destroying the contents. Once again I ask to separate any rebuilds these treewides cause into separate PRs, so they can be investigated precisely.
