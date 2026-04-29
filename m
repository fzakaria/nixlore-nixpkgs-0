From: "horriblename" <horriblename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doctest: pkgconfig adds `-ldoctest` when no such lib exists
Date: Wed, 29 Apr 2026 12:29:07 +0000
Message-ID: <514722.c4343651519@nixpkgs.nixlore.dev>
In-Reply-To: <514722@nixpkgs.nixlore.dev>
References: <514722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514722#issuecomment-4343651519
X-GitHub-Login: horriblename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems it's a bug upstream: https://github.com/doctest/doctest/issues/1098

bumping to v2.5.1+ should fix it
