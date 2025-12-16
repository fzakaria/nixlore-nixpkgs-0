From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: do not set server_host by default
Date: Tue, 16 Dec 2025 12:32:01 +0000
Message-ID: <469704.c3660302118@nixpkgs.nixlore.dev>
In-Reply-To: <469704@nixpkgs.nixlore.dev>
References: <469704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469704#issuecomment-3660302118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not set the default to `null`? That's a non-breaking change since the default is already to bind to all interfaces and it removes the warning for people who don't set the option.
But yeah, I don't think any warnings or release notes should be added until https://github.com/home-assistant/core/issues/157961 is resolved.
