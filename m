From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-adi: init at 0.12.0-1.3.1-1
Date: Thu, 21 May 2026 14:09:37 +0000
Message-ID: <522658.r4337650967@nixpkgs.nixlore.dev>
In-Reply-To: <522658@nixpkgs.nixlore.dev>
References: <522658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522658#pullrequestreview-4337650967
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that openocd-rp2040 is defined like this (an openocd.overrideAttrs in all-packages.nix), but could you try to define this new package in pkgs/by-name/? And possibly re-use some/most of "meta" from openocd?
