From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyspread: fix, adopt, modernize
Date: Thu, 01 Jan 2026 23:09:16 +0000
Message-ID: <466075.c3704214683@nixpkgs.nixlore.dev>
In-Reply-To: <466075@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075#issuecomment-3704214683
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I've found the toolbar icons issue is down to the line `makeWrapperArgs = [ "--set R_HOME ${lib.getLib R}/lib/R" ];`
which is required to start the app if it's built with `rpy2`.

edit 2025-01-10: fixed!
