From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: disable a failing test
Date: Mon, 04 May 2026 10:21:27 +0000
Message-ID: <516066.r4219167445@nixpkgs.nixlore.dev>
In-Reply-To: <516066@nixpkgs.nixlore.dev>
References: <516066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516066#pullrequestreview-4219167445
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I missed that failure on Hydra.
Looks indeed like a regression again.
Disabling the test looks like the way to go.
(We should probably deprecate this package in favour of scantpaper once we have that other one merged in nixpkgs.)
Thank you for the reports and the patch!

Reviewed-by: pacien <pacien@users.noreply.github.com>
