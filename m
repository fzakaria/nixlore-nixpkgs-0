From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Tue, 04 Aug 2026 05:32:11 +0000
Message-ID: <471079.r4850954616@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#pullrequestreview-4850954616
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks ok but is using old top-level definitions which are now discouraged. In this case I think you could add `by-name/ar/ark/wrapper.nix` as a passthrough for `ark`, so that it's `ark.wrapper` instead of `arkWrapper`.
