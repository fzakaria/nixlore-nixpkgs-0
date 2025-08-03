From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sun, 03 Aug 2025 10:51:55 +0000
Message-ID: <430267.c3148336696@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3148336696
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're not going to make nixos-apple-silicon switch to `ubootAppleM1`, at least not immediately. That would be entirely opt-in on the user's part. So...
> 
> > It'll be worse than what we have in nixos-apple-silicon (because it's lacking features)
> 
> ... what I said, as long as downstream has development it will _always_ be better than upstream...

There's a distinction between "lacking some optional features" and "lacking basic functionality and considered unusable by downstream" ("you need downstream", as per https://github.com/NixOS/nixpkgs/pull/430267#pullrequestreview-3081195235).

> > it'll confuse users thinking it might be something it's not.
> 
> It's upstream U-Boot for Apple M1... If you know what this is, you can just get the pieces together. If you don't know, there's no obvious way to replace uboot-asahi shipped in nixos-apple-silicon with this. I don't see how it would confuse users.

No, this defconfig is used for M1 **and M2** in downstream U-Boot. It's not obvious, and it will end up in bug reports. People with the necessary skillset to "piece everything together" and wanting to try upstream U-Boot can trivially come up with this expression on their own. Let's please not add this, this is a net negative in the current upstream state.
