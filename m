From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Thu, 14 Aug 2025 12:56:44 +0000
Message-ID: <433588.c3188360549@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#issuecomment-3188360549
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should not think about nixfmt anymore, but about "how can we run treefmt in update scripts?". This makes this a bit clearer, I think.

I have no problem switching it to use `treefmt`, but we still have the same problem of getting the properly configured `treefmt` into the environment, right?
