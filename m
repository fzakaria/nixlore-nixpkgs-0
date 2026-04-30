From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Thu, 30 Apr 2026 19:35:06 +0000
Message-ID: <514964.c4355601342@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4355601342
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar It looks like the issue was actually properly fixed on master in file/file@12b76648185104ce9118d8b5fa57aa34a77ad084; it just hasn't been included in a release yet.

Could it be worth updating to v5.47 and then applying this patch? I'll push a new commit that adds those changes for review
