From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Sat, 16 May 2026 18:39:03 +0000
Message-ID: <518335.c4467776544@nixpkgs.nixlore.dev>
In-Reply-To: <518335@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#issuecomment-4467776544
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that you still get a missmatch is interesting though.

It only happens inside of `nixpkgs-review`, not when building the package directly. The package works completely fine being built outside of `nixpkgs-review`. I couldn't find any issues while testing it. Music downloads fine, gets categorized correctly, etc. This is probably not directly related and doesn't block the PR I'd assume.
