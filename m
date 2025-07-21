From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.25.0 -> 0.26.0
Date: Mon, 21 Jul 2025 13:04:29 +0000
Message-ID: <426982.c3096716860@nixpkgs.nixlore.dev>
In-Reply-To: <426982@nixpkgs.nixlore.dev>
References: <426982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426982#issuecomment-3096716860
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux & aarch64-linux
- [x] executables tested on ARCHITECTURE
- [x] any change of upstream are verified
- [x] the motives for any special packaging choices are documented
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

##### Possible improvements

##### Comments

`nixpkgs#karakeep.tests.version` fails unless we update `version` in the test to `0.25.0`. I've mentioned again that the CLI version is not in sync with the rest of the package: https://github.com/karakeep-app/karakeep/issues/1607#issuecomment-3096408625

I'll push a commit to my own fork in after I've verified that it works.
