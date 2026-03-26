From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make overridable
Date: Thu, 26 Mar 2026 12:58:45 +0000
Message-ID: <503686.c4134543678@nixpkgs.nixlore.dev>
In-Reply-To: <503686@nixpkgs.nixlore.dev>
References: <503686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503686#issuecomment-4134543678
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Coorect. I'd argue that this way also has a value since that's what I guess I'd do if I had to hack on the test-driver and throw this against a VM test in a downstream project. When you're not caring about cross then, this is fine.

That's exactly what i am doing right now. :)

> That's fair. I'd propose to mark the whole option as `readOnly` then to make it clear that one isn't supposed to change it by hand, no?

Done! Plz have a look.
