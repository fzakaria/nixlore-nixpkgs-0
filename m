From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: use su from sudo-rs when enabled
Date: Sat, 28 Feb 2026 15:48:10 +0000
Message-ID: <495216.c3977334075@nixpkgs.nixlore.dev>
In-Reply-To: <495216@nixpkgs.nixlore.dev>
References: <495216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495216#issuecomment-3977334075
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that makes sense to me, cool!

I would however do it slightly differently, and have an option to set the `su` package in the `shadow` module, and then set that option from the `sudo-rs` module. That way things are overridable, and we have a clearer interface between the two modules.

What do you think?
