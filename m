From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: 1.4.1 -> 1.4.5; add update script
Date: Wed, 27 Aug 2025 14:10:12 +0000
Message-ID: <437372.c3228372290@nixpkgs.nixlore.dev>
In-Reply-To: <437372@nixpkgs.nixlore.dev>
References: <437372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437372#issuecomment-3228372290
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jcommand` is not special. All of them fail for the same reason.

Networking shouldn't be necessary because it only need to connect to loopback addresses, which is enabled by `__darwinAllowLocalNetworking = true;`.
