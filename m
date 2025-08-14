From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Thu, 14 Aug 2025 16:08:51 +0000
Message-ID: <432492.c3189015835@nixpkgs.nixlore.dev>
In-Reply-To: <432492@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#issuecomment-3189015835
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I noticed the ceph build breakage. I tested this by using the module from master on 25.05. Sorry, should have mentioned that.

It turns out my project won't end up using nfs-ganesha after all, so I don't have a need for this functionality anymore. I'll still try to update the PR to make the ceph dependency optional when I have some free time. Thanks for taking the time to look at it.
