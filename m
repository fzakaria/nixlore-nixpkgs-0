From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add CUDA changes to 25.11 release notes
Date: Wed, 29 Oct 2025 20:09:32 +0000
Message-ID: <456510.rc2475230551@nixpkgs.nixlore.dev>
In-Reply-To: <456510.rc2474354357@nixpkgs.nixlore.dev>
References: <456510@nixpkgs.nixlore.dev> <456510.rc2474354357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456510#discussion_r2475230551
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -16,6 +16,16 @@
>    If a newer C++ library feature is not available on the default deployment target, you will need to increase the deployment target.
>    See the Darwin platform documentation for more details.
>  
> +- A great number of changes to CUDA packaging:
> +  - CUDA 13 is now available.
> +  - Creation of CUDA package sets has been rewritten to remove module system evaluation.

> The multiplexing logic is gone entirely -- arguably it was a mistake to allow multiple versions of a single CUDA package within the package set.

Yes, absolutely. Now this would be a good item for the changelog: it's an intentional change, it's likely persistent, it's high-level, it says something about the direction, etc, etc. Modules are an internal detail and they are not a problem in themselves, it's the incompatibility with DI that was the reason we wanted to get rid of the previous implementation...
