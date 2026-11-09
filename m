From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] openssh: fix build with linkOpenssl = false
Date: Mon, 09 Nov 2026 16:50:51 +0000
Message-ID: <585569.c6745897320@nixpkgs.nixlore.dev>
In-Reply-To: <585569@nixpkgs.nixlore.dev>
References: <585569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585569#issuecomment-6745897320
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is broken on staging-next-26.05. to not throw away builds, i'll backport to there instead, push a commit to conditionalize the patch on `!linkOpenssl`, and then revert the conditionalization on staging-26.05.

#585574
