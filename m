From: "KapJI" <KapJI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternal-terminal: fix build
Date: Fri, 02 Oct 2026 11:43:46 +0000
Message-ID: <569401.c5951641862@nixpkgs.nixlore.dev>
In-Reply-To: <569401@nixpkgs.nixlore.dev>
References: <569401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569401#issuecomment-5951641862
X-GitHub-Login: KapJI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Macos failure is described on https://github.com/NixOS/nixpkgs/issues/568705

Alternatively this can be backported: https://github.com/MisterTea/EternalTerminal/blob/master/CMakeLists.txt#L267-L271

I also asked upstream for 7.0.1 release which should fix the build for all platforms: https://github.com/MisterTea/EternalTerminal/issues/882
