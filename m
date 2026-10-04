From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Sun, 04 Oct 2026 12:31:00 +0000
Message-ID: <548689.c5979940289@nixpkgs.nixlore.dev>
In-Reply-To: <548689@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#issuecomment-5979940289
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff is to match [upstream default geoclue.conf](https://gitlab.freedesktop.org/geoclue/geoclue/-/blob/master/data/geoclue.conf.in), [BeaconDB is the upstream default](https://gitlab.freedesktop.org/geoclue/geoclue/-/blob/master/meson_options.txt?ref_type=heads#L55-60) (other options can be documented in the option description imo), so omitting it is fine, the rest are basically making the defaults explicit, before it were split in different modules (its still there, but are also now in the geoclue module), I personally think the defaults should be in the geoclue module itself, but a module maintainer might think different, so that's why I am waiting.

I used github "Hide whitespace" to review it, it was pretty readable to me. But I agree smaller commits are better
