From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: apply transformations to keys within resolved section
Date: Tue, 28 Jul 2026 12:43:25 +0000
Message-ID: <535649.c5104288937@nixpkgs.nixlore.dev>
In-Reply-To: <535649@nixpkgs.nixlore.dev>
References: <535649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5104288937
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome. Just did a quick test with that null-filter patched in locally - set `DNS` and `Domains` to `null` in my configuration, switched to a NixOS-WSL generation with it, and everything works perfectly again, so that would be plenty for my use case!
