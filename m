From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages.chickenEggs.glut: fix eval on darwin
Date: Tue, 09 Sep 2025 15:04:53 +0000
Message-ID: <440201.c3271140495@nixpkgs.nixlore.dev>
In-Reply-To: <440201@nixpkgs.nixlore.dev>
References: <440201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440201#issuecomment-3271140495
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should revert? We will inevitably do things that break `nixpkgs-review` if it tries to eval broken packages and these contortions are unfortunate.
