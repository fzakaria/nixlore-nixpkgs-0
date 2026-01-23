From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.setuptools-rust: adjust setupHook inclusion condition
Date: Fri, 23 Jan 2026 00:23:18 +0000
Message-ID: <480005.c3787534057@nixpkgs.nixlore.dev>
In-Reply-To: <480005@nixpkgs.nixlore.dev>
References: <480005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480005#issuecomment-3787534057
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #476822 is the "real" issue here.

Thanks for the link ! @alois31 should be aware that this PR should work-around the substantial issue presented there. And damn you are right @uninsane - what you suggested seems right and it fixes the issue too, while not even triggering any rebuilds! See:

- https://github.com/NixOS/nixpkgs/pull/482863

This PR should be reverted if the above is accepted.
