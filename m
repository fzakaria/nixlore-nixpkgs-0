From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen: 6.19.5 introduces severe AMD IOMMU boot regression
Date: Tue, 03 Mar 2026 21:02:00 +0000
Message-ID: <496329.c3993518676@nixpkgs.nixlore.dev>
In-Reply-To: <496329@nixpkgs.nixlore.dev>
References: <496329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496329#issuecomment-3993518676
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, [d637c631f17ce22ea5b681b9e4ceac719ec09c7e](https://github.com/NixOS/nixpkgs/commit/d637c631f17ce22ea5b681b9e4ceac719ec09c7e) is the last unstable branch that is still safe.
