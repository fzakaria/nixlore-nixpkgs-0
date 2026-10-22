From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] patchelf: revert to previous version temporarily in notable cases
Date: Thu, 22 Oct 2026 11:50:43 +0000
Message-ID: <574271.c6340032790@nixpkgs.nixlore.dev>
In-Reply-To: <574271@nixpkgs.nixlore.dev>
References: <574271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574271#issuecomment-6340032790
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was tempted to add a top-level attribute for a different patchelf, but the version override is relatively simple.

@vcunat I wonder if this might still be a good idea to help with cleanup?  There's at least one other use of this (#576879), and I'll need to add another one for `patch-nupkgs`.  

I could do that if you think it's a good idea, or maybe we should make an issue to track them?
