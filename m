From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3*Packages.cfn-lint
Date: Mon, 11 Aug 2025 12:12:29 +0000
Message-ID: <432354.c3174503701@nixpkgs.nixlore.dev>
In-Reply-To: <432354@nixpkgs.nixlore.dev>
References: <432354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432354#issuecomment-3174503701
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the way forward is to add these to `disabledTests` and move on. If the rebuilds are 1000 or less target release-25.05, else staging-25.05.

Edit: I just noticed that the link to hydra shows a successful build.
