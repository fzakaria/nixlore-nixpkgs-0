From: "jpwilliams" <jpwilliams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 12:24:05 +0000
Message-ID: <430097.c3144408629@nixpkgs.nixlore.dev>
In-Reply-To: <430097@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097#issuecomment-3144408629
X-GitHub-Login: jpwilliams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @acid-bong: Hi there, hello and welcome to Nixpkgs. A couple more notes here to consider

Thanks! And thanks for the notes 🙂 

Made those changes. It seems like OfBorg is struggling to run:

```
error: Package ‘inngest-1.11.2’ in /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-core/pkgs/by-name/in/inngest/package.nix:40 has an unfree license (‘SSPL’), refusing to evaluate.
```

Anything I need to add here to help it? Figured it might add `NIXPKGS_ALLOW_UNFREE=1` automatically.
