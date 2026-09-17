From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Thu, 17 Sep 2026 18:19:33 +0000
Message-ID: <554081.c5719196094@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5719196094
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, `0.1.6-alpha.2` is out, but it doesn't pass the startup test.

This properly predicts that the built `dsh` at `0.1.6-alpha.2` is broken and won't start (yay?),
```fish
nix-build -A deepseek-harness.tests.web-boot --keep-failed
```
