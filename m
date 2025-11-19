From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: drop reference to rustc
Date: Wed, 19 Nov 2025 20:20:31 +0000
Message-ID: <462712.c3554483497@nixpkgs.nixlore.dev>
In-Reply-To: <462712@nixpkgs.nixlore.dev>
References: <462712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462712#issuecomment-3554483497
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really like patching the source in a way that won't be upstreamed, 

Maybe you can open an issue upstream so that they stop storing compilation commands, either unconditionally or depending on an environment variable during compilation ?
