From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-bluesky: init at 25.10, mautrix-gvoice: init at 26.11, mautrix-irc: init at 0-unstable-2026-11-16, mautrix-linkedin: init at 26.11, mautrix-twitter: init at 26.09, mautrix-zulip: init at 25.11
Date: Mon, 26 Oct 2026 01:34:37 +0000
Message-ID: <579016.c6406271065@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016#issuecomment-6406271065
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from your nixpkgs-review-gha run on `aarch64-darwin` and `mautrix-zulip`:

> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]

Add `__darwinAllowLocalNetworking = true;` to the module, then the tests should pass in nix sandbox
