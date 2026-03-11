From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi: deprecate phases
Date: Wed, 11 Mar 2026 04:40:48 +0000
Message-ID: <483716.c4036328005@nixpkgs.nixlore.dev>
In-Reply-To: <483716@nixpkgs.nixlore.dev>
References: <483716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483716#issuecomment-4036328005
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a bit odd with `nixpkgs-review`, and similar at the moment (due to the way it's called in `all-packages.nix` at the moment). It doesn't build even with `-a intel-oneapi.base`, so no fancy overview.

Nonetheless, just building this PR locally it seems to work as intended.

Note that it won't build when rebased onto current master (See #498190) but that's unrelated and thus not blocking
