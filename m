From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Sat, 11 Jul 2026 17:26:35 +0000
Message-ID: <536489.c4948026973@nixpkgs.nixlore.dev>
In-Reply-To: <536489@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#issuecomment-4948026973
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have read more on this and I now know what you were talking about on https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3511222798. The shell I shared is a complete overlay over the `nixpkgs` set that's why it "worked", but the concern you were presenting was when trying to use overrideScope, which I now understand that is a more idiomatic approach to adding custom packages downstream. 

Reading the leanPackages implementation really helped! I hope you can find more time to review this and again, sorry for bothering with my ignorance.

PS. I'm leaving the commits dirty for the moment so changes are easier to see, we can rebase when this is ready to merge.
