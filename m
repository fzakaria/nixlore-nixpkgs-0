From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rime-wanxiang: custom patches don't work
Date: Fri, 29 Aug 2025 14:02:15 +0000
Message-ID: <437188.c3237147357@nixpkgs.nixlore.dev>
In-Reply-To: <437188@nixpkgs.nixlore.dev>
References: <437188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437188#issuecomment-3237147357
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it fcitx5? The menu looks similar to mine:

https://github.com/user-attachments/assets/07181e01-408f-411b-b3d4-5b0264c199f2

where the "Deploy" button lies in the secondary menu of "万象拼音".

If it is not, try deploying the IME with `rime_deployer`, which can be found in the `librime` package.

Actually, #437189 is good because the compilation at build-time is really unnecessary. But I doubt whether this issue is relevant.
