From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Thu, 16 Oct 2025 19:28:22 +0000
Message-ID: <432318.c3412545105@nixpkgs.nixlore.dev>
In-Reply-To: <432318@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#issuecomment-3412545105
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled in udev files from #447819 in latest push. `50-android.rules` is due to be obsolete with systemd 258, so I'll drop that once #427968 lands in `master`, and `51-edl.rules` probably doesn't do anything at all because it's for qcom.

@shymega I stole the authorship information from 6814394537d60587b6d57250fe693275faf63f36, let me know if you want something else listed there (or nothing at all).
