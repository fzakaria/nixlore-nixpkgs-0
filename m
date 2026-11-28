From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supertuxkart: use cacert bundle instead of vendored CA bundle
Date: Sat, 28 Nov 2026 00:29:00 +0000
Message-ID: <577798.r6094611256@nixpkgs.nixlore.dev>
In-Reply-To: <577798@nixpkgs.nixlore.dev>
References: <577798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577798#pullrequestreview-6094611256
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, nix-cacert-scan confirms it no longer ships the vendored CA (built on x86_64-linux).

Reviewed-by: iedame <iedame@users.noreply.github.com>
