From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: wrap nvcc to make its output reproducible
Date: Sat, 21 Nov 2026 20:58:56 +0000
Message-ID: <591347.c7069148135@nixpkgs.nixlore.dev>
In-Reply-To: <591347@nixpkgs.nixlore.dev>
References: <591347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591347#issuecomment-7069148135
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the approach to the one similar to nvlink, e.g. a C++ based wrapper. The two wrappers now share code via a header, so the nvlink wrapper was touched. The wrappers are not 100% similar, as the nvcc wrapper needs to be built multiple times because it needs the path of the backend compiler and whether the nvcc version supports --frandom-seed. 

I hope this is what you meant by a similar approach.
