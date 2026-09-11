From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Fri, 11 Sep 2026 22:44:21 +0000
Message-ID: <539076.r5183867617@nixpkgs.nixlore.dev>
In-Reply-To: <539076@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#pullrequestreview-5183867617
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IDN patchwork introduced in the last push is a bit overreaching in my opinion. This is a lot of extra code to avoid an issue which can be resolved by correct configuration. I'm not fond of us patching lego for an issue which would be very uncommon in practice, and avoidable with documentation.

Otherwise the account locking looks good, and all the tests passed locally.
