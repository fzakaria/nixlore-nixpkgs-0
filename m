From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: add `whitelistRegex` option
Date: Fri, 06 Mar 2026 19:25:04 +0000
Message-ID: <484658.r3905586074@nixpkgs.nixlore.dev>
In-Reply-To: <484658@nixpkgs.nixlore.dev>
References: <484658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484658#pullrequestreview-3905586074
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure what else you changed besides `nonEmptyStr` but the whitelist regex no longer works. I tested with the following snippet:

```nix
networking.stevenblack.whitelistRegex = [
  ".*\.xyz"
];
```
