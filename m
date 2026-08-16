From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: 26.2.0 can hard-hang Intel iGPUs (i915) with certain apps (e.g. firefox, WezTerm)
Date: Sun, 16 Aug 2026 13:30:58 +0000
Message-ID: <553285.c5307680375@nixpkgs.nixlore.dev>
In-Reply-To: <553285@nixpkgs.nixlore.dev>
References: <553285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553285#issuecomment-5307680375
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch. ~~This does seem specific to Broadwell, which is pretty damn old, and~~ a new stable release is in 3 days... Do you think this will cause enough issues to justify an immediate backport?

Edit: it is not specific to Broadwell, Intel uses `brw_` structs everywhere even for modern targets.
