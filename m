From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkroot-utils: init at 0.5.3
Date: Fri, 10 Jul 2026 05:19:24 +0000
Message-ID: <536717.c4932241149@nixpkgs.nixlore.dev>
In-Reply-To: <536717@nixpkgs.nixlore.dev>
References: <536717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536717#issuecomment-4932241149
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing when building the derivation https://logs.ofborg.org/?key=nixos/nixpkgs.536717&attempt_id=4f07201c-2f38-4e02-b661-2a1857461c77

```
The following tests FAILED:
          9 - t-pico-deliver-world-news (Failed)
         10 - t-pico-deliver-wrong-news (Failed)
```

Are they flaky? because it succeeded recently.

@ofborg build mkroot-utils
