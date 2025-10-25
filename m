From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.parse: Default glibc ppc64 to ELFv1 ABI
Date: Sat, 25 Oct 2025 12:53:07 +0000
Message-ID: <451088.c3446670220@nixpkgs.nixlore.dev>
In-Reply-To: <451088@nixpkgs.nixlore.dev>
References: <451088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451088#issuecomment-3446670220
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't _think_ there was ever anyone actually running a full NixOS system on ppc64 with glibc ELFv2

I do! I deploy NixOS images for ppc62be-elfv2 for work, and this is something that I'll have to keep maintaining. I've pushed some PRs here and there where I could to fix ELFv2 builds.

> if anyone did, then I never got in touch with them when I worked on bootstrapping and patching stuff in Nixpkgs for ppc64.

In my case, I'm cross-compiling to ppc62be-elfv2, so I didn't have much of an opinion for bootstrapping. Don't hesitate to ping me for such issues, but I might be slow to respond…

I'm sorry I'm late to the party, but I think this PR might have benefited from a message in the release notes, since it is a breaking change.
