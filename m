From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam26Packages.livebook: 0.18.4 -> 0.18.5
Date: Sun, 08 Feb 2026 13:58:48 +0000
Message-ID: <488311.c3867229919@nixpkgs.nixlore.dev>
In-Reply-To: <488311@nixpkgs.nixlore.dev>
References: <488311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488311#issuecomment-3867229919
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this with:

```
LIVEBOOK_PORT=9082 LIVEBOOK_IFRAME_PORT=9083 nix run github:r-ryantm/nixpkgs/auto-update/beam26Packages.livebook#livebook -- start
```

It works fine in Chromium, but it feels like it's getting more and more sluggish in Firefox with every release.
