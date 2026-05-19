From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.donut-shellcode: clear executable-stack flag
Date: Tue, 19 May 2026 13:05:47 +0000
Message-ID: <521863.c4488031049@nixpkgs.nixlore.dev>
In-Reply-To: <521863@nixpkgs.nixlore.dev>
References: <521863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521863#issuecomment-4488031049
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it work on `aarch64-linux` it needs a patch. I got it working, but the patch is too invasive, so I'll just leave it as an `x86_64-linux` fix instead.
