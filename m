From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 17 Sep 2025 18:32:50 +0000
Message-ID: <443747.r3235496600@nixpkgs.nixlore.dev>
In-Reply-To: <443747@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#pullrequestreview-3235496600
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested and working!

The missing `-h`/hostname makes for some broken links, as shown in some of the tests linking to `null.host`:

```
machine: (finished: must succeed: phetch -r gopher://localhost/1~bob/custom, in 0.05 seconds)
--- RESPONSE ---
iaaaaaaa                null.host       1
```
Also see the comment on setting listener=systemd, or mark as broken on non-linux.

Otherwise, the package, module and tests all look good afaict :rocket:
