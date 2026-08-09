From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: clarify release note conventions
Date: Sun, 09 Aug 2026 13:30:06 +0000
Message-ID: <490845.rc3743949318@nixpkgs.nixlore.dev>
In-Reply-To: <490845.patch.77b21fad9fe0@nixpkgs.nixlore.dev>
References: <490845@nixpkgs.nixlore.dev> <490845.patch.77b21fad9fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490845#discussion_r3743949318
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -571,7 +571,10 @@ If a contributor does not want committers to push to their branch, they must unc
>  
>  ### Release notes
>  
> -If you removed packages or made some major NixOS changes, write about it in the next release notes in [`nixos/doc/manual/release-notes`](./nixos/doc/manual/release-notes).
> +If you added or removed a NixOS module, or made other breaking or significant NixOS changes, write about it in the next NixOS release notes in [`nixos/doc/manual/release-notes`](./nixos/doc/manual/release-notes).
> +
> +If you made major or breaking changes to a package (other than removal), write about it in the next Nixpkgs release notes in [`doc/release-notes`](./doc/release-notes).
> +Package removals should not get a Nixpkgs release note, as [an alias should be added instead](./pkgs/README.md#steps-to-remove-a-package-from-nixpkgs).

It is more direct to write in present tense, i.e. "If you add or remove a ..."
