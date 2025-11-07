From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: fix cuda build, cleanup
Date: Fri, 07 Nov 2025 20:52:11 +0000
Message-ID: <459450.c3504897773@nixpkgs.nixlore.dev>
In-Reply-To: <459450@nixpkgs.nixlore.dev>
References: <459450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459450#issuecomment-3504897773
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this provides any performance benefits, since todds doesn't try to use any CUDA specific OpenCV features.

Regardless, it builds and converts files fine.

@NixOS/nixpkgs-merge-bot merge
