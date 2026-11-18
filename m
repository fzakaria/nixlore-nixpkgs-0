From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocp: fix aarch64-linux build
Date: Wed, 18 Nov 2026 00:02:04 +0000
Message-ID: <588711.c6964684476@nixpkgs.nixlore.dev>
In-Reply-To: <588711@nixpkgs.nixlore.dev>
References: <588711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588711#issuecomment-6964684476
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, reproduced, the correct fix would be to set `depsBuildBuild = [ buildPackages.stdenv.cc ];`
