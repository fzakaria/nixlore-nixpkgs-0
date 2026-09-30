From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kitty: 0.48.2 -> 0.49.0
Date: Wed, 30 Sep 2026 01:59:37 +0000
Message-ID: <567503.c5902577126@nixpkgs.nixlore.dev>
In-Reply-To: <567503@nixpkgs.nixlore.dev>
References: <567503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567503#issuecomment-5902577126
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think backporting shader-slang is reasonable for this since its obviously has breaking changes. Either we pick security fixes as patches or mark kitty as insecure on 26.05
