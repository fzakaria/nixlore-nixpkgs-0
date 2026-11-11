From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Pass `-s` when `enableRTCTrimming` is enabled
Date: Wed, 11 Nov 2026 13:00:57 +0000
Message-ID: <585920.c6796511077@nixpkgs.nixlore.dev>
In-Reply-To: <585920@nixpkgs.nixlore.dev>
References: <585920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585920#issuecomment-6796511077
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
This was a good catch and it sucks that I have missed this. My personal chrony module uses these options, so I should've known better.

I've figured out a bit more was missing and the PR didn't quite scratch the itch, so this is succeded by #586701 which I'd like you to test if you can.

Thanks,
vifino.
