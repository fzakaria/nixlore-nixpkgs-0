From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 13:21:02 +0000
Message-ID: <506150.r4095059403@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4095059403
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @yzhou216,

I added `finalAttrs` to ensure other users can override the fetched URL.
I received very helpful explanations on the NixOS Discourse, and I do see exactly why I should use it (because of the overrides).

Also, I addressed @eclairevoyant 's comments.

Please see other recent comments for more details.

Thank you all!
