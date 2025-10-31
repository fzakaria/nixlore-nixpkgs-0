From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Fri, 31 Oct 2025 00:46:26 +0000
Message-ID: <432318.c3470864062@nixpkgs.nixlore.dev>
In-Reply-To: <432318@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#issuecomment-3470864062
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pulled in udev files from #447819 in latest push. `50-android.rules` is due to be obsolete with systemd 258, so I'll drop that once #427968 lands in `master`, and `51-edl.rules` probably doesn't do anything at all because it's for qcom.
> 
> @shymega I stole the authorship information from [6814394](https://github.com/NixOS/nixpkgs/commit/6814394537d60587b6d57250fe693275faf63f36), let me know if you want something else listed there (or nothing at all).

@timschumi You mean the `meta` attrset? You didn't specify a line range in the link, so I wasn't sure.
