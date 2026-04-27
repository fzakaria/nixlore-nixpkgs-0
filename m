From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: 1.0.175 -> 1.0.194
Date: Mon, 27 Apr 2026 08:04:08 +0000
Message-ID: <512303.c4325246649@nixpkgs.nixlore.dev>
In-Reply-To: <512303@nixpkgs.nixlore.dev>
References: <512303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512303#issuecomment-4325246649
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a blocker for this PR, but why do we vendor the lock file here? 
Can we not just use the normal fetchCargoVendor?
