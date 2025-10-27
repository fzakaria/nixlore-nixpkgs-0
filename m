From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Mon, 27 Oct 2025 15:34:55 +0000
Message-ID: <453904.c3451936423@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#issuecomment-3451936423
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODOs for me that emerged from a call with @hsjobeki (and afterwards):

- [x] reduce readme:
  - [x] delete solutions for not implemented problems, just state problems
  - [x] maybe take out in depth IFD explanation
- [x] create small enduser docs for fetchDenoDeps in user manual
- [x] add code comments for complex functions
- [x] deno.lock file has different primary purpose than expected, document this in readme
- [x] add myself as maintainer in
  - [x] meta attrset
  - [x] /maintainers/maintainer-list.nix
  - [x] /ci/OWNERS
- [x] make sure that diagram uses consistent naming with code
- [x] change fetcher and file structure transformer to do 3-to-2 lockfile combi in file structure-transformer
- [x] fix args mess
- [x] do e2e test fod invalidation
- [x] implement file integrity checks
- [ ] make ci run tests
- [ ] maybe rate limit simultaneous downloads when using `Promise.all`
- [ ] squash commits
