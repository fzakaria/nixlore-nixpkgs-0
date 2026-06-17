From: "bkaney" <bkaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 17:13:24 +0000
Message-ID: <532525.c4733269997@nixpkgs.nixlore.dev>
In-Reply-To: <532525@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#issuecomment-4733269997
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the treefmt failure — `license = with licenses; [ mit asl20 ];` needs to be multi-line per nixfmt:

```nix
license = with licenses; [
  mit
  asl20
];
```

Force-pushed with the fix. Both commits have `Assisted-by: Claude (Anthropic)` trailers as required by the AI policy.
