From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Sun, 25 Oct 2026 20:52:18 +0000
Message-ID: <512577.c6403111570@nixpkgs.nixlore.dev>
In-Reply-To: <512577@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#issuecomment-6403111570
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried tracing back when the value was written as "1" and not "true" but it goes way further back than when I added that test, so I don't know how that happened. Anyway, fixed now. Thanks for catching it.
