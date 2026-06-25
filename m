From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfconf: 4.20.0 -> 4.21.2
Date: Thu, 25 Jun 2026 10:05:04 +0000
Message-ID: <535207.c4798074145@nixpkgs.nixlore.dev>
In-Reply-To: <535207@nixpkgs.nixlore.dev>
References: <535207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535207#issuecomment-4798074145
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we don't package development Xfce versions in nixos-unstable.

I am aware of xfwl4, and of course packaging 4.21 reduces the work when 4.22 is out, but since upstream [does not provide](https://gitlab.xfce.org/xfce/xfwl4/-/blob/xfwl4-4.21.0/README.md?ref_type=tags&plain=1#L142) user support at this point, so this is probably best live in a separate branch or a separate flake (I guess I will try that myself in a few weeks)
