From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Tue, 10 Feb 2026 21:29:53 +0000
Message-ID: <456839.c3880812023@nixpkgs.nixlore.dev>
In-Reply-To: <456839@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#issuecomment-3880812023
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are those patches only in Mesa main or also 26.0.0?

In main ([1](https://gitlab.freedesktop.org/mesa/mesa/-/commit/4c699087d446cac93c0b6685bb7b5ff00d04cab8), [2](https://gitlab.freedesktop.org/mesa/mesa/-/commit/41b9dc3a2cdf1e3163d517bd7cfc8c8738e8db92)), cherry-picked to staging/26.0 ([3](https://gitlab.freedesktop.org/mesa/mesa/-/commit/bc5810e6d1599aa3db4e387b403cda4774c20d57), [4](https://gitlab.freedesktop.org/mesa/mesa/-/commit/e19ccb0e9d3897ce99e5604c8af520958115a384)). You prolly know better than me how their backporting pipeline works, if that's enough etc.

> Do you have a link to the PRs?

PR links are in the comments above each `fetchpatch` call.
