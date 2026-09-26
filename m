From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: add disabledTests support
Date: Sat, 26 Sep 2026 19:20:55 +0000
Message-ID: <552282.r5326932105@nixpkgs.nixlore.dev>
In-Reply-To: <552282@nixpkgs.nixlore.dev>
References: <552282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552282#pullrequestreview-5326932105
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

not a meson expert, but looks good to me. tested with `glib` (`.tests.withChecks`) which currently disables tests with ad-hoc `sed`. this is a marked improvement :D

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
