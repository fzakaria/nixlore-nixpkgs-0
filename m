From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Tue, 24 Feb 2026 02:09:48 +0000
Message-ID: <469315.c3948466623@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-3948466623
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to remove the `initialPrefs` option and `initial_preferences` file for now. Settings that have no effect are probably not good to have around.

I'm not quite sure what the rationale is behind splitting up the `policies` and `extraOpts` settings? If the idea here is simply that one value could be shared between chromium and brave, I think it might be a good tradeoff to make the end user do the "//" merge instead of us, to reduce the module size.
