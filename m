From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Fri, 13 Nov 2026 14:50:45 +0000
Message-ID: <579213.r5892948238@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#pullrequestreview-5892948238
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again, @ccicnce113424 ! I cannot spot any more functional deficiencies.

A remark: The security of the hardened virtualbox package now relies fundamentally on the wrapper force-setting `VBOX_NIX_APP_SHARE_DIR`. This might come as an unpleasent surprise to a hypothetical user that uses the package without the NixOS module. On the other hand, I'd argue that a lot of packages' security relies on being installed properly with NixOS modules or simply on the way they are used, so this is defendible (in my opinion). Ultimatelly, it's up to the maintainers to decide.
