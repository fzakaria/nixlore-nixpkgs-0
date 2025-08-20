From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: use a different hammer for the `CF_NOESCAPE` bug
Date: Wed, 20 Aug 2025 11:54:56 +0000
Message-ID: <435148.c3205957840@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148#issuecomment-3205957840
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure it works, FWIW. As in, I read the whole (wonderful) investigation by @tnytown, tried a bunch of less hacky things, and they all reproduced the original bug with both the old and new LLVM, but this keeps it fixed under LLVM 14 and keeps it fixed under the new LLVM. (I believe @Atemu no longer uses macOS.)

But certainly it would be good for someone who actually uses `emacs-macport` to take this for a little spin.
