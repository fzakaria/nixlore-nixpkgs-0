From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gothub: init at 0-unstable-2026-10-14
Date: Thu, 14 May 2026 14:40:02 +0000
Message-ID: <520005.r4290745880@nixpkgs.nixlore.dev>
In-Reply-To: <520005@nixpkgs.nixlore.dev>
References: <520005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520005#pullrequestreview-4290745880
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I can't fetch anything when trying to access `http://127.0.0.1:3000/nixos/nixpkgs` (could also be my network or a misconfiguration from me)

`gothub serve` also doesn't work, but this might be solved by a service
Could be worth setting `GOTHUB_SETUP_COMPLETE` to `true` to avoid the big yellow message
