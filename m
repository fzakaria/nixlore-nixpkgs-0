From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchance: Fix startup failure
Date: Thu, 18 Jun 2026 02:18:47 +0000
Message-ID: <532833.c4737241297@nixpkgs.nixlore.dev>
In-Reply-To: <532833@nixpkgs.nixlore.dev>
References: <532833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532833#issuecomment-4737241297
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest updating patchance to 1.4.0 rather than fixing on 1.1.0.
Haven't looked at the diffs there but Qt5 -> Qt6 which might need more work than patching the current version out but I think version update is inevitable.

and 1.4.0 should contain Houston4444/Patchance#11
