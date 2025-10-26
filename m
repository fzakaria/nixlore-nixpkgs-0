From: "backtail" <backtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knobkraft-orm: init at 2.7.1
Date: Sun, 26 Oct 2025 19:13:09 +0000
Message-ID: <454672.c3448833913@nixpkgs.nixlore.dev>
In-Reply-To: <454672@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672#issuecomment-3448833913
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this a mistake on my end or just normal?

OfBorg reports the following for the x64_86_linux build:

```bash
error: hash mismatch in fixed-output derivation '/nix/store/q59g9bk2kwh20sr8ir00gz5d5yjkb75r-source.drv':
         specified: sha256-HoqFBkxXlmbWaFPOVvO0zUhlDBVzz++T6Fgf0MAuyao=
            got:    sha256-rcIbtIXTm1sNMCbs6W5DS/9KeMkWWhUdwReW++nW2Qc=
error: 1 dependencies of derivation '/nix/store/q5izjyv5iv1h0zdc06my4dp07wvv9j76-KnobKraft-orm-2.7.1.drv' failed to build
```

as found here: https://logs.ofborg.org/?attempt_id=5dd435e2-7f0a-4dbd-9f68-4c5a49a46591&key=nixos%2Fnixpkgs.454672

Should I update the hash? I thought removing the `leaveDotGit` option would make it so that the hash became stable again.

Also, every architecture has their own hash... How would I account for that?
