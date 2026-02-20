From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Fri, 20 Feb 2026 21:50:07 +0000
Message-ID: <468728.c3937317865@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3937317865
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tested the following version ([stremio-linux-shell: init at 1.0.0-beta.13]. However, just like my previous experience on January 14 (see my comment above) launching this newer version of stremio still causes my PC to crash. I am then forced to reboot my PC to get back into NixOS unstable. I am referring to [8a0debe](https://github.com/NixOS/nixpkgs/commit/8a0debedb2cc83786fbf0c9d92d68f119eccd9d8)
> 
> And here is the output of RUST_BACKTRACE=full stremio when I get lucky and my PC does not crash:

Sorry, I'm unable to reproduce this and there's nothing in the provided logs that indicates a packaging issue that could cause the problem you're experiencing. (In fact, I've seen all of these log lines on my end as well.)

If this is a system-level crash, please provide kernel logs (`journalctl -b -1`) and steps to reliably reproduce it. A minimal reproducible example (e.g., a minimal NixOS config that reproduces the issue) would be ideal.

Without a reproducible case or crash logs, I'm afraid there isn’t anything actionable here.
