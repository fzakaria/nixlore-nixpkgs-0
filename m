From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: remove sentry
Date: Sat, 09 Aug 2025 12:16:15 +0000
Message-ID: <432209.r3102937008@nixpkgs.nixlore.dev>
In-Reply-To: <432209@nixpkgs.nixlore.dev>
References: <432209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432209#pullrequestreview-3102937008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Removing the sentry DSN here makes sense, independently from the request from upstream: We don't want telemetry in Nixpkgs and if so only with explicit opt-in.

The request to name this "unofficial" is unreasonable. Nothing in Nixpkgs is an "official" distribution in terms of their upstream package. Everything in Nixpkgs is maintained by Nixpkgs maintainers, nobody else. There might be overlapping maintainers and upstream maintainers for some packages, but that doesn't make any package in Nixpkgs more or less official.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
