From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio6: 6.1.7 -> 6.1.10
Date: Thu, 10 Dec 2026 07:35:33 +0000
Message-ID: <596705.c7578812334@nixpkgs.nixlore.dev>
In-Reply-To: <596705@nixpkgs.nixlore.dev>
References: <596705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596705#issuecomment-7578812334
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210073533.IxyqINMKCKxpfJ8G52uSRp3wDXfO-vIeIHZlOqGkEuM@z>

> > Thanks for this! Please ensure you check all applicable boxes under the `Things done` section.
> 
> Is there still problems with this PR ? Thanks.

No problems. Committers are busy so sometimes it takes a moment. This is why we have `passthru.updateScript` for version bumps like this -- [`r-ryantm`](https://github.com/r-ryantm) opens a PR using [`nixpkgs-update`](https://github.com/NixOS/infra/blob/main/non-critical-infra/modules/nixpkgs-update/README.md) (which has a [queue](https://nixpkgs-update-logs.nixos.org/~supervisor/queue.html)) and it allows maintainers to merge the PRs for the packages they maintain using the merge bot upon successful testing. See #591328.
