From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-adi: init at 0.12.0-1.3.1-1
Date: Thu, 21 May 2026 14:20:25 +0000
Message-ID: <522658.c4509177621@nixpkgs.nixlore.dev>
In-Reply-To: <522658@nixpkgs.nixlore.dev>
References: <522658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522658#issuecomment-4509177621
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor I'll gladly try. Is the current approach applicable in pkgs/by-name?
> 
> Or are you suggesting a different approach and not just moving the code?

I think the expression should work fine in ./pkgs/by-name, just take `openocd` as input.
