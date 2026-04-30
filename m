From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Thu, 30 Apr 2026 08:15:25 +0000
Message-ID: <513796.r4203517624@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#pullrequestreview-4203517624
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approach LGTM, and i think the trade-offs wrt to compatibility vs performance are worth it. 

The only open question from my side is whether it's low-risk enough to still get this into the 26.05 release or whether we should just revert to the tried & tested remarshal implementation for now and consider json2x or other solutions after that release?

Reviewed-by: phaer <phaer@users.noreply.github.com>
