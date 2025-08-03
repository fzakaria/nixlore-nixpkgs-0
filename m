From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sun, 03 Aug 2025 10:01:39 +0000
Message-ID: <430267.c3148311404@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3148311404
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not going to make nixos-apple-silicon switch to `ubootAppleM1`, at least not immediately. That would be entirely opt-in on the user's part. So...

> It'll be worse than what we have in nixos-apple-silicon (because it's lacking features)

... what I said, as long as downstream has development it will *always* be better than upstream...

> it'll confuse users thinking it might be something it's not.

It's upstream U-Boot for Apple M1... If you know what this is, you can just get the pieces together. If you don't know, there's no obvious way to replace uboot-asahi shipped in nixos-apple-silicon with this. I don't see how it would confuse users.
