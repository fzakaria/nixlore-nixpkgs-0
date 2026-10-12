From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .github/PULL_REQUEST_TEMPLATE: reorder checkboxes
Date: Mon, 12 Oct 2026 23:18:53 +0000
Message-ID: <572612.rc4253176594@nixpkgs.nixlore.dev>
In-Reply-To: <572612.patch.848ad0dcfee8@nixpkgs.nixlore.dev>
References: <572612@nixpkgs.nixlore.dev> <572612.patch.848ad0dcfee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572612#discussion_r4253176594
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,26 +10,26 @@ For new packages please briefly describe the package or provide a link to its ho
> 
> +- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
> +- [ ] Follows the [automation/AI policy].
>  - Built on platform:
>    - [ ] x86_64-linux
>    - [ ] aarch64-linux
>    - [ ] aarch64-darwin
> +- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.

_Personally_ I'd nest this under `tested, as applicable`. "Checking the binaries run" is still a form of testing, even if it's not automated.

One might make a similar argument for nixpkgs-review, although that's closer to 'building' than 'testing' IMO.
