From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix inappropriate usage of rust.envVars.setEnv
Date: Sat, 08 Nov 2025 18:55:48 +0000
Message-ID: <430368.c3506801289@nixpkgs.nixlore.dev>
In-Reply-To: <430368@nixpkgs.nixlore.dev>
References: <430368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430368#issuecomment-3506801289
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fixes static builds of `rusttls-ffi` and `libimagequant` on `x86_64-linux`.
