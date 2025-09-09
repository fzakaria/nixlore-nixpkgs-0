From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: setting NIX_DEBUG breaks RUNPATH of resulting binaries
Date: Tue, 09 Sep 2025 22:59:14 +0000
Message-ID: <434096.c3272542178@nixpkgs.nixlore.dev>
In-Reply-To: <434096@nixpkgs.nixlore.dev>
References: <434096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434096#issuecomment-3272542178
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elliotberman thanks, that screenshot helps. I’ll reproduce locally, and trace the setup hook that drops the rpath inputs. Once I isolate it, I’ll send a fix + a tiny regression test
