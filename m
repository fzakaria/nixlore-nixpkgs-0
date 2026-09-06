From: "haoren-zhou" <haoren-zhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: avoid rewriting boot order on update
Date: Sun, 06 Sep 2026 14:07:00 +0000
Message-ID: <545167.c5559755957@nixpkgs.nixlore.dev>
In-Reply-To: <545167@nixpkgs.nixlore.dev>
References: <545167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545167#issuecomment-5559755957
X-GitHub-Login: haoren-zhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor Thanks for the review! Would you consider backporting this to `release-26.05`? This fixes bootloader updates on affected firmware while preserving the existing behavior otherwise, so stable users may benefit as well. Thanks!
