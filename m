From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 23:46:30 +0000
Message-ID: <543078.r5474942567@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#pullrequestreview-5474942567
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is much easier for me to understand, thank you! Sorry it resulted in less functionality, but hopefully it's reasonable to add back in smaller, future PRs.

I left a bunch of nits, but overall I'm pretty happy with how this is looking.

I'm giving you a shipit because I trust you to resolve these without needing another once-over from me. However, feel free to request my review again if you think it's warranted.

I tried running `firefox_decrypt`, and the test is getting hung waiting for the "Remove" button to appear ([here](https://github.com/booxter/nixpkgs/blob/c1bd4885da8a3b6673becf63cc20d2b85d2ed528/nixos/tests/firefox_decrypt.nix#L53-L54)). Using the functionality you added here, I was able to watch the test happen in real time and confirm that the button absolutely is appearing, so this is some OCR quirk. I cannot imagine how it would be introduced by your changes. I tried tweaking it back to a qemu test, but got tired of waiting for a kernel + qemu build. Hopefully you can figure it out? Let me know if you need me in order to reproduce the issue.

Reviewed-by: jfly <jfly@users.noreply.github.com>
