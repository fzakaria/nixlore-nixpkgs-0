From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Wed, 17 Jun 2026 22:20:14 +0000
Message-ID: <532586.r4520027823@nixpkgs.nixlore.dev>
In-Reply-To: <532586@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#pullrequestreview-4520027823
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've quickly set up Sure locally and hit an error after completing onboarding. The signup/onboarding flow works, but the dashboard crashes:

```
ActionView::Template::Error (Malformed version number string n/a: unknown)
```

Sure looks for a `.sure-version` file that doesn't exist in the nix package yet.
