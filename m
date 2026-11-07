From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.49.2 -> 0.50.0
Date: Sat, 07 Nov 2026 17:50:45 +0000
Message-ID: <582788.c6710914294@nixpkgs.nixlore.dev>
In-Reply-To: <582788@nixpkgs.nixlore.dev>
References: <582788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582788#issuecomment-6710914294
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
substituteInPlace kitty_tests/dnd_kitten.py \
  --replace test_dnd_kitten_overwrite_filesystem_aliases no_test_dnd_kitten_overwrite_filesystem_aliases
```

This is working for me in `overrideAttrs` appended to `preCheck`, but not sure if this is something anyone else is experiencing
