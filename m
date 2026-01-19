From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPluginsUpdater: fix script
Date: Mon, 19 Jan 2026 18:31:19 +0000
Message-ID: <481678.r3679235467@nixpkgs.nixlore.dev>
In-Reply-To: <481678@nixpkgs.nixlore.dev>
References: <481678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481678#pullrequestreview-3679235467
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually no, the script still doesn't work

```
error:
       … while evaluating attribute 'BetterLua-vim'

       … while evaluating attribute 'homePage'
         at «string»:19:26:
           18|     inherit (value) pname version;
           19|     inherit (value.meta) homePage;
             |                          ^
           20|     checksum =

       error: attribute 'homePage' missing
       at «string»:19:26:
           18|     inherit (value) pname version;
           19|     inherit (value.meta) homePage;
             |                          ^
           20|     checksum =
       Did you mean homepage?
```
