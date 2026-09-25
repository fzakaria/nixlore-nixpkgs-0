From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: pin go.mod's go directive to nixpkgs' Go version
Date: Fri, 25 Sep 2026 09:51:38 +0000
Message-ID: <566631.c5830390471@nixpkgs.nixlore.dev>
In-Reply-To: <566631@nixpkgs.nixlore.dev>
References: <566631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566631#issuecomment-5830390471
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so that works. I'll close this PR and open a new one using `buildGo127Module`, given its a distinct approach.
