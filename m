From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: make mpv dependency optional
Date: Mon, 01 Jun 2026 16:15:41 +0000
Message-ID: <525593.r4402826224@nixpkgs.nixlore.dev>
In-Reply-To: <525593@nixpkgs.nixlore.dev>
References: <525593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525593#pullrequestreview-4402826224
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I...don't really like this. It's very misleading, since the jukebox feature cannot be disabled. You can already achieve the same thing by overriding mpv to `null`.
