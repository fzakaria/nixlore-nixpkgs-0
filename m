From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Thu, 22 Oct 2026 03:32:57 +0000
Message-ID: <571984.c6332012539@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#issuecomment-6332012539
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> first off, thank you for your effort. This is a little too much for me to review but I saw some good things in here which we definitely need in nixpkgs. But other large parts of this read to me that they are just fixes of broken upstream code. Therefore it would be more beneficial to submit patches to upstream that the whole ecosystem benefits and not just nixpkgs.

Thanks for your review @nagy! Most of the changes in the patches directly against chicken in this PR are so that we can support installing eggs into their own output paths (i.e. into a store hierarchy), which upstream does not support in their cross chicken strategy, since they assume all eggs get installed into the same file hierarchy. For the `.target` inconsistency, I've sent in an email to their mailing list and hope to hear back soon!
