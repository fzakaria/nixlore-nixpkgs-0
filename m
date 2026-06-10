From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Wed, 10 Jun 2026 14:36:18 +0000
Message-ID: <526161.c4671374590@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-4671374590
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't write anything in the release notes for the Ceph change since it looked like there were no user-facing changes.
However just in case there's anything relevant for users of edge cases (I dunno, maybe some fuse-related environment variables were slightly changed), could we maybe get a summary entry in the release notes for the general migration?
Sort of a "hey, if you use any FUSE filesystems you might now be able to use `FUSE_KERN_DEVICE` or some other libfuse 3.x stuff" for the 4 people who do fancy stuff with FUSE but aren't subscribed to this issue yet.
