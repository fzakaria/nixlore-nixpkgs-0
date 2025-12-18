From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: 13.2.0 -> 14.0.0
Date: Thu, 18 Dec 2025 14:06:55 +0000
Message-ID: <467112.c3670451376@nixpkgs.nixlore.dev>
In-Reply-To: <467112@nixpkgs.nixlore.dev>
References: <467112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467112#issuecomment-3670451376
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is completely broken on Darwin (patches don't even apply) and also broken on aarch64-linux (tests fail). Reverting.
