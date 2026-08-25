From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Tue, 25 Aug 2026 07:55:49 +0000
Message-ID: <554686.c5407259530@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5407259530
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2: Alright, so the latest version (08eff661f245e0b315bc338e2e236cfe8864c3e0) does pass the tests, does not include any "mute" for the cluster health, and generally.… well.… works.

Things that we should eventually do in #420491 are IPv6, RADOS, RBD, and maybe a full S3 setup, and also cleaning up the conditional stuff (*withCephfs*) which I didn't incorporate in the above version.
All of that is a solid Later™ IMHO tho.
