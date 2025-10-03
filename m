From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 19:35:38 +0000
Message-ID: <437723.c3366975323@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3366975323
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you confirm again, is this `config` being a fixpoint? If so, mayve add two three words to the comment above the snippet

On October 3, 2025 6:59:40 PM UTC, Connor Baker ***@***.***> wrote:
>@ConnorBaker commented on this pull request.
>
>
>
>On pkgs/top-level/config.nix:
>
>Make sure that specifying these as config options doesn't change evaluation semantics. (Note to self: this was observed while tooling around in `nix-nixpkgs-review` trying to generate attribute paths of packages which depend on CUDA.)
>
