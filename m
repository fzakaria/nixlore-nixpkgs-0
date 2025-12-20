From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang-tools: add support for -cxx-isystem
Date: Sat, 20 Dec 2025 08:01:51 +0000
Message-ID: <462747.c3677555488@nixpkgs.nixlore.dev>
In-Reply-To: <462747@nixpkgs.nixlore.dev>
References: <462747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462747#issuecomment-3677555488
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a crucial component to have `clangd` work, unchanged unstable and master are not very usable for weeks now to do c++ development. So (at least for me), it is a somewhat critical problem that can be fixed with an unlikely-to-cause-trouble patch.
Would it be possible to cherrypick this change to master, or would that mess up the merge cycle ?
