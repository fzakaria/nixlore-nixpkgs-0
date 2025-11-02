From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/request-reviews: untangle owner-related bash code
Date: Sun, 02 Nov 2025 16:08:27 +0000
Message-ID: <457503.c3478073440@nixpkgs.nixlore.dev>
In-Reply-To: <457503@nixpkgs.nixlore.dev>
References: <457503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457503#issuecomment-3478073440
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see jobs failing like this currently:

```
/nix/store/2yw28m2xvw8mllrk638l99p4bk1qnbv0-request-reviews/bin/.request-reviewers.sh-wrapped: line 62: entry: unbound variable
```

Should be fixed in #457838.
