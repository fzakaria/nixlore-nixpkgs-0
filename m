From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-tui: 0.2.0 -> 0.6.0
Date: Tue, 16 Dec 2025 10:12:01 +0000
Message-ID: <463635.c3659778392@nixpkgs.nixlore.dev>
In-Reply-To: <463635@nixpkgs.nixlore.dev>
References: <463635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463635#issuecomment-3659778392
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @yzhou216 I suspect it's a problem with ELF header. We may prevent this setting `CGO_ENABLED = 0;` to `buildGoModule` in `package.nix`. Can you make this change?
> 
> @yzhou216 did you have the chance to add this setting in `package.nix` and see if it resolves the issue?

Sorry for the late reply, my computer broke down recently, and I had to get it fixed.  I tried setting it, but it still segfaults at runtime.
