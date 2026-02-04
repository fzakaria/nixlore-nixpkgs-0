From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Wed, 04 Feb 2026 11:20:19 +0000
Message-ID: <478575.c3846856676@nixpkgs.nixlore.dev>
In-Reply-To: <478575@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#issuecomment-3846856676
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I'm still not sure why the [eval comparison](https://github.com/NixOS/nixpkgs/actions/runs/21642035700?pr=478575#summary-62384529274) thinks these packages have been removed; they _are_ still there:

 Added packages (0)

 Removed packages (6)
- [jetbrains.idea](https://search.nixos.org/packages?channel=unstable&show=jetbrains.idea&from=0&size=50&sort=relevance&type=packages&query=jetbrains.idea)
- [jetbrains.phpstorm](https://search.nixos.org/packages?channel=unstable&show=jetbrains.phpstorm&from=0&size=50&sort=relevance&type=packages&query=jetbrains.phpstorm)
- [jetbrains.pycharm](https://search.nixos.org/packages?channel=unstable&show=jetbrains.pycharm&from=0&size=50&sort=relevance&type=packages&query=jetbrains.pycharm)
- [jetbrains.rider](https://search.nixos.org/packages?channel=unstable&show=jetbrains.rider&from=0&size=50&sort=relevance&type=packages&query=jetbrains.rider)
- [jetbrains.ruby-mine](https://search.nixos.org/packages?channel=unstable&show=jetbrains.ruby-mine&from=0&size=50&sort=relevance&type=packages&query=jetbrains.ruby-mine)
- [jetbrains.webstorm](https://search.nixos.org/packages?channel=unstable&show=jetbrains.webstorm&from=0&size=50&sort=relevance&type=packages&query=jetbrains.webstorm)

 Changed packages (9)
- [jetbrains.clion](https://search.nixos.org/packages?channel=unstable&show=jetbrains.clion&from=0&size=50&sort=relevance&type=packages&query=jetbrains.clion)
- [jetbrains.datagrip](https://search.nixos.org/packages?channel=unstable&show=jetbrains.datagrip&from=0&size=50&sort=relevance&type=packages&query=jetbrains.datagrip)
- [jetbrains.dataspell](https://search.nixos.org/packages?channel=unstable&show=jetbrains.dataspell&from=0&size=50&sort=relevance&type=packages&query=jetbrains.dataspell)
- [jetbrains.gateway](https://search.nixos.org/packages?channel=unstable&show=jetbrains.gateway&from=0&size=50&sort=relevance&type=packages&query=jetbrains.gateway)
- [jetbrains.goland](https://search.nixos.org/packages?channel=unstable&show=jetbrains.goland&from=0&size=50&sort=relevance&type=packages&query=jetbrains.goland)
- [jetbrains.idea-oss](https://search.nixos.org/packages?channel=unstable&show=jetbrains.idea-oss&from=0&size=50&sort=relevance&type=packages&query=jetbrains.idea-oss)
- [jetbrains.mps](https://search.nixos.org/packages?channel=unstable&show=jetbrains.mps&from=0&size=50&sort=relevance&type=packages&query=jetbrains.mps)
- [jetbrains.pycharm-oss](https://search.nixos.org/packages?channel=unstable&show=jetbrains.pycharm-oss&from=0&size=50&sort=relevance&type=packages&query=jetbrains.pycharm-oss)
- [jetbrains.rust-rover](https://search.nixos.org/packages?channel=unstable&show=jetbrains.rust-rover&from=0&size=50&sort=relevance&type=packages&query=jetbrains.rust-rover)

cc @NixOS/nixpkgs-ci
