From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minimal-bootstrap: Add supporting packages for gcc-ng refactor
Date: Mon, 27 Jul 2026 19:03:01 +0000
Message-ID: <532616.c5095569595@nixpkgs.nixlore.dev>
In-Reply-To: <532616@nixpkgs.nixlore.dev>
References: <532616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532616#issuecomment-5095569595
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 
Thanks, rebased and fixed the meta attributes.

In the process I found that the top-level packages for `libmpc` and `mpfr` indicate LGPLv2+ while they have been relicensed as LGPLv3+, so I'll create a separate PR for that real quick.
