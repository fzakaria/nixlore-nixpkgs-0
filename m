From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Wed, 28 Jan 2026 10:12:24 +0000
Message-ID: <481461.r3715820123@nixpkgs.nixlore.dev>
In-Reply-To: <481461@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#pullrequestreview-3715820123
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might also want to add an `outputCheck`, to confirm that none of the regular outputs refer to the `npm` output, to avoid pulling that in accidentally at run-time (?).

(you'll need to enable `__structuredAttrs` for that if that's not the case already)
