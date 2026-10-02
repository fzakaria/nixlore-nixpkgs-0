From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lk-jwt-service: 0.4.4 -> 0.8.0
Date: Fri, 02 Oct 2026 17:09:14 +0000
Message-ID: <569498.c5957438937@nixpkgs.nixlore.dev>
In-Reply-To: <569498@nixpkgs.nixlore.dev>
References: <569498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569498#issuecomment-5957438937
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a release note and a commit to use the custom `healthcheck` binary in the test. I'm not sure whether the latter is any good, happy to drop it again.
Also enabled structuredAttrs, produces identical output according to `nix store make-content-addresed`.
