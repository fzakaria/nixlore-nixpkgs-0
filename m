From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Sat, 14 Nov 2026 11:34:44 +0000
Message-ID: <587731.c6876663004@nixpkgs.nixlore.dev>
In-Reply-To: <587731@nixpkgs.nixlore.dev>
References: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731#issuecomment-6876663004
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to hear this patch fixes it for you!

Once the patch is merged, we can definitely include it. Adding the unmerged patch is also an option (your issue seems severe enough to warrant that), but I (or someone else) would have to take a closer look at the patch in that case, to make sure it is sound.

Maybe also consider chiming in upstream to confirm that you observed the same issue and that the patch fixes it for you.
