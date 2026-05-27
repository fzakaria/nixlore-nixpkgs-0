From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Wed, 27 May 2026 00:42:29 +0000
Message-ID: <522847.c4550245480@nixpkgs.nixlore.dev>
In-Reply-To: <522847@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#issuecomment-4550245480
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hey, would you be able to rebase onto staging? Just means that #523510 will be in the tree and thus builds will be fixed on staging.
> 
> Hi, the cleanup is complete and the branch has been rebased onto staging as requested. The updated commit also addresses the GCC 13 build issues on Darwin. I’ve successfully built it on aarch64-darwin, and I expect it will also resolve the issue on x86_64-darwin. I’ve added logic to exclude gettext from nativeBuildInputs when building GCC/GNAT 13 to avoid header conflicts on Darwin. Let me know if this causes any issues on linux.
> 
> At the moment, the GNAT 13 darwin build is failing at stage2, and I’m not yet sure whether I’ll be able to resolve it. GNAT 14/15 should continue to build as expected across all platforms based on the fixes in the previous commit, but to be extra certain I will rebuild GNAT/GCC 14/15 on aarch64-darwin and aarch64-linux. That will take some time, and I’ll update once it’s complete.
> 
> I’ve split the changes into two commits to keep them more manageable, let me know if you’d prefer them squashed.

GCC 13/14/15 and GNAT 14/15 have been successfully built on both aarch64-darwin and aarch64-linux.
