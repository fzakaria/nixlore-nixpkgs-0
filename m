From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: default `useEmbeddedBitmaps` to `true` on 26.05
Date: Fri, 24 Apr 2026 11:12:38 +0000
Message-ID: <454989.r4169977261@nixpkgs.nixlore.dev>
In-Reply-To: <454989@nixpkgs.nixlore.dev>
References: <454989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454989#pullrequestreview-4169977261
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be reverted.

Don't make every user's configuration a fractal of slightly different behaviours depending on when the user installed their systems. It's rude, and makes the same config behave differently for people for no obvious reasons.

This is doubly-more-rude if a user shares their config and ***correctly*** uses the `system.stateVersion` from the install time. They may see that while sharing the same config, the installed system behaves differently than expected.
