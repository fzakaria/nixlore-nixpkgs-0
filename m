From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nprt: init at 1.0.0
Date: Thu, 15 Oct 2026 20:32:32 +0000
Message-ID: <571981.c6201688360@nixpkgs.nixlore.dev>
In-Reply-To: <571981@nixpkgs.nixlore.dev>
References: <571981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571981#issuecomment-6201688360
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheeeng Thanks for the review run! I've narrowed the aarch64-darwin build failure down to a test that binds to localhost, which the darwin sandbox disallows. I did some digging and nixpkgs has `__darwinAllowLocalNetworking` for this, which I've now set. Could you run the review again? It should build now.
