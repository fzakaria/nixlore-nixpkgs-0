From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetx: 2.11.3 -> 2.11.5
Date: Fri, 15 May 2026 20:59:32 +0000
Message-ID: <500343.c4463581207@nixpkgs.nixlore.dev>
In-Reply-To: <500343@nixpkgs.nixlore.dev>
References: <500343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500343#issuecomment-4463581207
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and seems to be working fine - haven't tested on a real radio though. One thing I noticed when running the simulator is:

```
20ms: f_stat(/SOUNDS/en/SYSTEM/mixwarn2.wav) = error 2 (No such file or directory)
20ms:   not found
20ms: f_stat(/SOUNDS/en/SYSTEM/mixwarn3.wav) = error 2 (No such file or directory)
20ms:   not found
20ms: f_stat(/SOUNDS/en/SYSTEM/timovr1.wav) = error 2 (No such file or directory)
20ms:   not found
20ms: f_stat(/SOUNDS/en/SYSTEM/timovr2.wav) = error 2 (No such file or directory)
20ms:   not found
20ms: f_stat(/SOUNDS/en/SYSTEM/timovr3.wav) = error 2 (No such file or directory)
```

Not exactly sure how this is supposed to work, whether it's our build that's busted or just I'm missing some configuration.
