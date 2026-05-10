From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-*: enable separateDebugInfo if not already enabled
Date: Sun, 10 May 2026 18:28:21 +0000
Message-ID: <518637.r4259746359@nixpkgs.nixlore.dev>
In-Reply-To: <518637@nixpkgs.nixlore.dev>
References: <518637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518637#pullrequestreview-4259746359
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nevermind, I requested this in case we needed to revert it per package if something went wrong. A little more thought and I realize we'll almost never need to revert it.

The diff looks good. Approving without building because this change doesn't affect builds and runtime behaviour.

Reviewed-by: thefossguy <thefossguy@users.noreply.github.com>
