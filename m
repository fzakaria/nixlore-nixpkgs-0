From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant: disable racy tests
Date: Tue, 10 Nov 2026 17:51:53 +0000
Message-ID: <585822.c6774883453@nixpkgs.nixlore.dev>
In-Reply-To: <585822@nixpkgs.nixlore.dev>
References: <585822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585822#issuecomment-6774883453
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All tests or just a few from https://github.com/music-assistant/server/blob/dev/tests/providers/sendspin/test_dsp_channel_alignment.py#L298-L417 ?

2/6 have failed so far. It seemed more prudent to bypass them all.

P.S. Happy to change it to a list of known tests if you prefer.
