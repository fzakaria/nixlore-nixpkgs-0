From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Thu, 30 Apr 2026 14:15:58 +0000
Message-ID: <513796.c4353204403@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4353204403
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only open question from my side is whether it's low-risk enough to still get this into the 26.05 release or whether we should just revert to the tried & tested remarshal implementation for now and consider json2x or other solutions after that release?

I think it's probably fine, @yayayayaka do you have any input on this?
