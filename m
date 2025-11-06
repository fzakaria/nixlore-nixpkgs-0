From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: run nixDowloadDeps without configuration cache
Date: Thu, 06 Nov 2025 20:16:51 +0000
Message-ID: <455979.c3499231773@nixpkgs.nixlore.dev>
In-Reply-To: <455979@nixpkgs.nixlore.dev>
References: <455979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455979#issuecomment-3499231773
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering what is the best way to test this PR since I am not using the configuration cache anywhere (that I know of.) I also understand that `nixpkgs-review` will not test this PR since it (in theory) only affects rebuilding the MITM cache.

Ideally there would be one or more test cases that are broken without the fix and work with the fix applied. We also want to make sure that the fix won't break existing packages when they try to update the MITM cache.
