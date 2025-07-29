From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{beta,devedition}-unwrapped: 141.0b9 -> 142.0b3
Date: Tue, 29 Jul 2025 20:08:38 +0000
Message-ID: <428458.c3133896708@nixpkgs.nixlore.dev>
In-Reply-To: <428458@nixpkgs.nixlore.dev>
References: <428458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428458#issuecomment-3133896708
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We try to stay on top of SDK updates, but they’re not always even backwards‐compatible, so we can’t necessarily backport them to stable branches. I don’t think we’d want to try and match the schedule of Mozilla’s CI, at least. We could stub out the function in a smarter way than patching, but getting a notification when they switch to a new major version seems legitimately useful.
