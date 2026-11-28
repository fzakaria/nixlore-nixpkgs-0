From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/mautrix: unify bridge modules
Date: Sat, 28 Nov 2026 11:04:06 +0000
Message-ID: <581772.c7238305439@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#issuecomment-7238305439
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128110406.-SIVEKFASnU88Q6fBDe07yvC_1kyQnwpSsVXFll5-ps@z>

Why `type = <service>`. Would it not be better for the module to gather whats happening based on what services.matrix.bridges.* is? that seems more logical to me.

I figure it would also be better to instead of having everything contained in one file, still have seperate files, but do something like what the arr stack does and have a mkconfig or master config that each bridge branches off of. It will make maintainabiity a lot better having the bridges stay seperated than having them all in one file like this. Unifying them into an explicit option set is a good idea, as a large file like this, I think I dislike.

(annoyed at CI for not pinging me over the discord module, you should ping all the mautrix maintainers so everyone can have a say on this.)
