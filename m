From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware.displaylink: fix unknown driver assertion
Date: Wed, 25 Feb 2026 17:33:05 +0000
Message-ID: <491981.c3960837244@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981#issuecomment-3960837244
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I like the extraDriverNames approach since it's a way to clearly bypass a control, and should come with a warning that bypassing the control could lead to strange behavior
could add a .silenceWarning = lib.mkDefault false; to enforce the warning and allow a user to silence it.
