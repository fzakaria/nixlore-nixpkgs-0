From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Tue, 19 Aug 2025 23:13:20 +0000
Message-ID: <435004.c3202786139@nixpkgs.nixlore.dev>
In-Reply-To: <435004@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#issuecomment-3202786139
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Thanks for the deep review. I've:
1. created a PR to https://github.com/louwrentius/fio-plot/pull/156 and used that commit to pull in my patch and removed my in-tree patch file;
2. removed `with lib;` in the various `meta` sections;
3. added a `pythonImportsCheck` for `pyan3` (module names itself "pyan", apparently);
4. removed things like `python3Packages.foo` and instead moved `foo` into the args directly;
5. added a `meta.mainProgram` to `fio-plot`;
6. made sure that it still builds;

I think that's everything. Please let me know if there's more work to do!
