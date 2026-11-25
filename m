From: "djkey" <djkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia, nvidia-x11: fix suspend-then-hibernate and hybrid-sleep when kernelSuspendNotifier is disabled
Date: Wed, 25 Nov 2026 16:00:47 +0000
Message-ID: <592513.c7167513932@nixpkgs.nixlore.dev>
In-Reply-To: <592513@nixpkgs.nixlore.dev>
References: <592513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592513#issuecomment-7167513932
X-GitHub-Login: djkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! This is actually my very first PR, and to make sure I didn’t mess it up, I fed my notes to an AI agent and asked it to polish the text and look for related issues—which is why it ended up looking too ‘perfect’ and artificial.

To explain how I tested this: I had a local clone of nixpkgs and added a rebuild alias in my config:
```bash
nrs-local="sudo nixos-rebuild switch -I nixpkgs=/mnt/storage/nixpkgs"
```
and I made these changes directly to `nvidia.nix` and `builder.sh` as I worked through the problem. I used this build on my laptop for over a week to make sure everything worked reliably, and only recently started figuring out how to fork nixpkgs and submit a proper PR.

The current description is what I originally wrote down for myself as a cheat sheet: to keep track of what I changed and why. Essentially, I’m using the agent simply as a translator of my notes into English, which, as far as I understand, is permitted by the policy and doesn’t require AI authorship tags.
