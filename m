From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-json: cannot handle custom feeds
Date: Thu, 04 Sep 2025 03:44:53 +0000
Message-ID: <439338.c3251708859@nixpkgs.nixlore.dev>
In-Reply-To: <439338@nixpkgs.nixlore.dev>
References: <439338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439338#issuecomment-3251708859
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah when i go to `https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json` in a browser, it returns a 302 and redirects me to login with a Microsoft account.

i'd wager the script wasn't intended to handle any authentication. i'd recommend opening an enhancement issue or finding a workaround that doesn't require an azure nuget server.
