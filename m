From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: Fix compilation issues
Date: Tue, 06 Oct 2026 21:47:47 +0000
Message-ID: <569012.c6026064140@nixpkgs.nixlore.dev>
In-Reply-To: <569012@nixpkgs.nixlore.dev>
References: <569012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569012#issuecomment-6026064140
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bisected down to where the first build failure was. (As always, a staging-next merge), and inside was a `boost: boost189 -> boost191` bump. So this is why I pinned to `boost189`.

The other failures are probably due to `gcc: 15 -> 16`. Haven't checked though.

---
