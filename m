From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-rs: 0.14.4 -> 0.15.3
Date: Sun, 19 Jul 2026 23:34:32 +0000
Message-ID: <534714.c5017796202@nixpkgs.nixlore.dev>
In-Reply-To: <534714@nixpkgs.nixlore.dev>
References: <534714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534714#issuecomment-5017796202
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the `isobmff` failure might be due to `test_fmp4_bayer_roundtrip` using some tempdir function (could that silently fail somehow?)
Edit: Answer is no, apparently. Setting TMPDIR doesn't fix the test.
