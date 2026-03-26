From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make overridable
Date: Thu, 26 Mar 2026 12:54:58 +0000
Message-ID: <503686.c4134513826@nixpkgs.nixlore.dev>
In-Reply-To: <503686@nixpkgs.nixlore.dev>
References: <503686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503686#issuecomment-4134513826
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what you just tried totally makes sense, although that would not use the hostPkgs

Coorect. I'd argue that this way also has a value since that's what I guess I'd do if I had to hack on the test-driver and throw this against a VM test in a downstream project. When you're not caring about cross then, this is fine.

> I am not sure at this point if we should fix the way you just tried or remove it, as we can still go the nixpkgs overlays route

That's fair. I'd propose to mark the whole option as `readOnly` then to make it clear that one isn't supposed to change it by hand, no?
