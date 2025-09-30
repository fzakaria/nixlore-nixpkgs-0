From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 30 Sep 2025 07:10:58 +0000
Message-ID: <434721.c3350326807@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#issuecomment-3350326807
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd thanks. I have picked up and applied the patch. 
From my testing, the interactive test `nix build .#cryptpad.passthru.tests.cryptpad.driverInteractive` builds and runs all tests successfully. However, the non-interactive `nix build .#cryptpad.passthru.tests.cryptpad`, breaks due to some problems with the `webdriver`, and I think the problem might be how the headless Firefox is configured. I am looking into that and will update you.
