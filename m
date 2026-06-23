From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: 1.25.0 -> 1.26.0
Date: Tue, 23 Jun 2026 19:53:35 +0000
Message-ID: <503256.c4782917259@nixpkgs.nixlore.dev>
In-Reply-To: <503256@nixpkgs.nixlore.dev>
References: <503256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503256#issuecomment-4782917259
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's a build failure on `x86_64-linux`, which seems related to (?possibly) Korean translations?

@sithlord48 Can you look at the build logs for this? Maybe we need to fix it upstream? Or disable the test?
