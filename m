From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshift: 4.16.0 -> 4.19.0-202505210330
Date: Tue, 21 Oct 2025 07:54:48 +0000
Message-ID: <454083.c3425268274@nixpkgs.nixlore.dev>
In-Reply-To: <454083@nixpkgs.nixlore.dev>
References: <454083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454083#issuecomment-3425268274
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks heaps for this!

Ofc!

> I'm guessing that's a no on the multiple versions? As I said in the ticket - happy for that to be the case, just wanting check that's the way it's meant to work 😁

I'm just a package maintainer, so I don't think I have the knowledge to answer this.  IIRC, Nixpkgs does have a policy for build systems.  If they are expected to be backwards compatible, then we only maintain a single version of it (e.g. many people are working on fixing the regression with CMake 4.0 right now).  I'm not sure if the same rules apply to this, tho.

@Defelo @Sigmanificient, any idea on how the versioning works?
