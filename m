From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish
Date: Wed, 01 Oct 2025 19:23:23 +0000
Message-ID: <447625.c3357820210@nixpkgs.nixlore.dev>
In-Reply-To: <447625@nixpkgs.nixlore.dev>
References: <447625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447625#issuecomment-3357820210
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, seems fine. I've seen the output mismatch myself so that would be something to look in to, but isn't a failure.

```
𑁱 hydra-check fish --arch x86_64-linux
Build Status for fish.x86_64-linux on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/fish.x86_64-linux
✔  fish-4.1.1  2025-10-01  https://hydra.nixos.org/build/308575807
✔  fish-4.1.0  2025-09-28  https://hydra.nixos.org/build/308446856
```
