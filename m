From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 29 Mar 2026 12:49:30 +0000
Message-ID: <446307.c4150098856@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4150098856
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj https://discourse.nixos.org/t/how-to-correctly-provide-cli-suggestions-for-a-binary-behind-systemd-run/76606/6

I'd like to hear your opinion on this. As from my side: It's fine for me, that there's no auto-completion, if you are not root (I assume that `sh`. I'd at least add this information to the wiki page.

The same problem applies to `zsh`. That's inside the completion script of `zsh`:
```
    # Prepare the command to obtain completions
    requestComp="${words[1]} __complete ${words[2,-1]}"
```
From the logs:
```
About to call: eval cscli __complete  ""
```
so it's the same command with the same reason again.

What's your opinion? Others are also of course allowed to share their thoughts!
