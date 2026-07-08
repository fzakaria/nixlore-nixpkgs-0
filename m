From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: fix launch failure with EGL-only glew
Date: Wed, 08 Jul 2026 15:54:06 +0000
Message-ID: <539294.c4916666435@nixpkgs.nixlore.dev>
In-Reply-To: <539294@nixpkgs.nixlore.dev>
References: <539294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539294#issuecomment-4916666435
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m also puzzled as to why such a major change was merged into a minor 2.3 release, especially since it broke many downstream applications.

As far as I understand, the thing that made it work before is that Arch patch (not upstream) that was now removed in Arch and nixpkgs. But I don't understand why that patch was removed from Arch. The "no longer necessary" part of that sounds like there's a cleaner solution, but I'm not sure what that is.

@yxz9 Do you happen to know if this change EGL -> GLX change has any effect on Wayland, e.g. _if_ Meshlab worked there before, does it still work on it now? If possible, could you try it?

I'm not using Wayland so I don't really know. I'm not an expert on EGL vs GLX and just read that that EGL is considered "more modern" by some than GLX so I'm wondering if there's anything this change could break.
