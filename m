From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: 0.17.1 -> 0.17.2
Date: Mon, 15 Sep 2025 15:45:25 +0000
Message-ID: <443169.r3225290738@nixpkgs.nixlore.dev>
In-Reply-To: <443169@nixpkgs.nixlore.dev>
References: <443169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443169#pullrequestreview-3225290738
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good and livebook seems to work fine.

To test, I ran the command below and checked that the notebooks in the Learn tab work.

```
LIVEBOOK_PORT=9082 LIVEBOOK_IFRAME_PORT=9083 nix run github:r-ryantm/nixpkgs/auto-update/livebook#livebook -- start
```

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
