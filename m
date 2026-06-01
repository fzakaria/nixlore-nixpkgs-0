From: "xela-zone" <xela-zone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/readme: link to release 26.05 on hydra
Date: Mon, 01 Jun 2026 13:42:50 +0000
Message-ID: <526037.rc3334570458@nixpkgs.nixlore.dev>
In-Reply-To: <526037.rc3334123222@nixpkgs.nixlore.dev>
References: <526037@nixpkgs.nixlore.dev> <526037.rc3334123222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526037#discussion_r3334570458
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -47,9 +47,9 @@ Here are some of the main ones:
>  Nixpkgs and NixOS are built and tested by our continuous integration system, [Hydra](https://hydra.nixos.org/).
>  
>  * [Continuous package builds for unstable/master](https://hydra.nixos.org/jobset/nixos/trunk-combined)
> -* [Continuous package builds for the NixOS 25.11 release](https://hydra.nixos.org/jobset/nixos/release-25.11)
> +* [Continuous package builds for the NixOS 26.05 release](https://hydra.nixos.org/jobset/nixos/release-26.05)
>  * [Tests for unstable/master](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
> -* [Tests for the NixOS 25.11 release](https://hydra.nixos.org/job/nixos/release-25.11/tested#tabs-constituents)
> +* [Tests for the NixOS 26.05 release](https://hydra.nixos.org/job/nixos/release-26.05/tested#tabs-constituents)

blaming the readme, last time this was changes was in a6ec4bf80852ba8a8d7094de80741b1c8281c8ec , as part of the relaseing of 25.11. 

looking at the other files in that commit, the equivalent for this release was 2b4a48d5456349bf07fccd8693b6565f205f2c91 , and the bug report drop down only has stable and unstable in it again.
