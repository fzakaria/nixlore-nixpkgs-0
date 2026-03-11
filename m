From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Wed, 11 Mar 2026 17:06:57 +0000
Message-ID: <496329.c4040734048@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-4040734048
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old comment, zen 6.19.5 had a severe iommu regression inherited from vanilla. Vanilla 6.19.6 has reported issues with laptop audio, amd graphics stability, and Nvidia dkms builds. Seeing as the laptop audio issue was reported on 6.19.6-zen1, Zen probably didn't apply mitigations to 6.19.6-zen1: it runs, but not well.
