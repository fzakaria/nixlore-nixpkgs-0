From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus-unwrapped: 26.11.14.04 -> 26.12.01.03, fix updateScript
Date: Fri, 04 Dec 2026 04:55:14 +0000
Message-ID: <597032.r6183524046@nixpkgs.nixlore.dev>
In-Reply-To: <597032@nixpkgs.nixlore.dev>
References: <597032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597032#pullrequestreview-6183524046
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the update script and it works.

By the way, the update script of `everest` had the same problem before it was merged (https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2880994060), and when I fixed it, I actually checked whether `olympus-unwrapped` had the same problem (because I wrote them using the same Azure APIs), and there was no problem. Maybe I just overlooked. If we want to use the same approach as the update script of `everest`, there is https://everestapi.github.io/olympusupdater.txt.

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
