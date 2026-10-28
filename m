From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Use monotonic time
Date: Wed, 28 Oct 2026 19:44:50 +0000
Message-ID: <579659.c6478901765@nixpkgs.nixlore.dev>
In-Reply-To: <579659@nixpkgs.nixlore.dev>
References: <579659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579659#issuecomment-6478901765
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I was working on [nixos-test-driver: Add timestamps to TerminalLogger](https://github.com/NixOS/nixpkgs/pull/579662#top) and saw there were instances where it'd make more sense to use the monotonic version (specifically [here](https://github.com/NixOS/nixpkgs/pull/579659/changes#diff-2d338576ad17b45993235c4d783524c3d44c8d6ee2e523added06c0fe8d0de44L266-R269)). We also already use it elsewhere in the test driver, so I figured I'd put it up as a separate PR to keep the diff smaller. I'm no expert on the underlying behavior change, but I think it makes sense to use the same "type" throughout?
