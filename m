From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: add plugin support
Date: Wed, 10 Dec 2025 23:22:03 +0000
Message-ID: <450849.c3639350039@nixpkgs.nixlore.dev>
In-Reply-To: <450849@nixpkgs.nixlore.dev>
References: <450849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450849#issuecomment-3639350039
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will close this PR in favor of #468812.

This implementation is problematic since multiple plugins depend on each other. So dependencies has to be specified at runtime.
