From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: enable turbo extension
Date: Tue, 17 Nov 2026 12:50:53 +0000
Message-ID: <588782.c6948536538@nixpkgs.nixlore.dev>
In-Reply-To: <588782@nixpkgs.nixlore.dev>
References: <588782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588782#issuecomment-6948536538
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a tool specifically made for phpstan. Normally it just gets downloaded when you run phpstan, but that doesn't work on Nix. (It's a binary in C++ to make parts of phpstan much faster)

I don't see what the benefit would be to make it a seperate extension. But perhaps I'm missing something.
