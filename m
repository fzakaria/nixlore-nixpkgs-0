From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Sat, 14 Mar 2026 06:39:16 +0000
Message-ID: <476183.c4059760709@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#issuecomment-4059760709
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is #499751 in action. Can we just ignore the `compare` failure, if all the rest pass? I've also run the compare locally against the correct versions of nixpkgs, and it does pass.
