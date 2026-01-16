From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: patch bug when compiling with nvcc
Date: Fri, 16 Jan 2026 15:07:55 +0000
Message-ID: <480716.r3671327734@nixpkgs.nixlore.dev>
In-Reply-To: <480716@nixpkgs.nixlore.dev>
References: <480716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480716#pullrequestreview-3671327734
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note that it is a philosophical questions whether nixpkgs should accommodate for bugs in proprietary software like this or support compiling software for the proprietary CUDA platform at all, but assuming that NVCC/CUDA support is wanted at the cost of patches, this is the way to go.

Reviewed-by: yuyuyureka <yuyuyureka@users.noreply.github.com>
