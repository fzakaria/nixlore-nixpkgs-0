From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrunfw: fix build failure when cross compiling to aarch64-linux
Date: Thu, 04 Jun 2026 16:05:47 +0000
Message-ID: <526447.c4623953028@nixpkgs.nixlore.dev>
In-Reply-To: <526447@nixpkgs.nixlore.dev>
References: <526447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526447#issuecomment-4623953028
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, libkrun, the only consumer of this in-tree, does not build cross whatsoever, due to _a bunch_ of issues. Reverting.
