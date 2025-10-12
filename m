From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildComposerProject2: all FODs broken
Date: Sun, 12 Oct 2025 17:06:30 +0000
Message-ID: <451395.c3394945760@nixpkgs.nixlore.dev>
In-Reply-To: <451395@nixpkgs.nixlore.dev>
References: <451395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451395#issuecomment-3394945760
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes mentioned in [this comment](https://github.com/NixOS/nixpkgs/pull/451148#issuecomment-3393703743) were introduced in [composer/composer@0300bca](https://github.com/composer/composer/commit/0300bca7ef4e6050418758161ff423196567d2d9), about seven months ago, just before the release of Composer 2.8.7.

I still don’t quite understand the issue here. If there were a reliability problem with `buildComposerProject2`, we would likely have noticed it much earlier. How come this issue is only surfacing now?

While I don't have the time to work on this, and I don't work with PHP any longer, I still feel responsible, I'll try my best to help fixing this in any case. That said, I would not advise to go back to the version 1 of the builder.
