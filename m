From: "v-ji" <v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dinish: build from source, use installFonts
Date: Fri, 05 Jun 2026 07:16:50 +0000
Message-ID: <528161.r4434299165@nixpkgs.nixlore.dev>
In-Reply-To: <528161@nixpkgs.nixlore.dev>
References: <528161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528161#pullrequestreview-4434299165
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your contribution! I didn’t know about `installFonts`, that looks very clean and it’s good that the web font is made available as well. However, I’m getting a hash mismatch for the source. Could you check that?

```
error: hash mismatch in fixed-output derivation '/nix/store/804mhw93h1bp3n7z0mq08dzybns56ps1-source.drv':
         specified: sha256-3kJlE7qCLoCtSZo4s7WgxTnj+H08UbVetGlDzb8xrEw=
            got:    sha256-xwusj7nHSLducn9GG0Whr6lJebiV5GPBd69IGZiTeh4=
error: Cannot build '/nix/store/drf4545250v6ni818jxwj6jlsbii2w27-dinish-4.007.drv'.
```
