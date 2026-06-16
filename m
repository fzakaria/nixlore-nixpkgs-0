From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Tue, 16 Jun 2026 06:10:54 +0000
Message-ID: <531952.r4503609103@nixpkgs.nixlore.dev>
In-Reply-To: <531952@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#pullrequestreview-4503609103
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core impl SGTM, but I think we could refine the type-checking to align better with what the format actually supports. We can use `shouldFail` and `shouldPass` to exercise the type-checking against nix structures that can/cannot be represented as configobj.
