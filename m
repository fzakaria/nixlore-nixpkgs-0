From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: remove unused useFetchCargoVendor logic
Date: Sat, 24 Oct 2026 00:25:50 +0000
Message-ID: <578099.c6377493115@nixpkgs.nixlore.dev>
In-Reply-To: <578099@nixpkgs.nixlore.dev>
References: <578099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578099#issuecomment-6377493115
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox:
```
  metric                 before      after  change
attrset
  lookups               319,742    319,708    -0.01%
list
  list elements         486,565    486,555    -0.00%
parser
  expressions           241,717    241,701    -0.01%
calls
  env elements        1,399,816  1,399,686    -0.01%
  envs made             763,120    763,028    -0.01%
  function calls        641,347    641,257    -0.01%
  primop calls          349,370    349,368    -0.00%
  symbols                49,717     49,716    -0.00%
  thunks avoided      1,176,928  1,176,830    -0.01%
  thunks made         1,553,785  1,553,745    -0.00%
  values made         3,773,045  3,773,005    -0.00%
memory
  envs                 16.5 MiB   16.5 MiB    -0.01%
  gc total allocated  275.3 MiB  275.2 MiB    -0.04%
  lists                 3.7 MiB    3.7 MiB    -0.00%
  symbols             533.2 KiB  533.2 KiB    -0.00%
  values               57.6 MiB   57.6 MiB    -0.00%
```
