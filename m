From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: init at 0.7.0
Date: Sun, 09 Nov 2025 16:40:50 +0000
Message-ID: <460074.c3508508515@nixpkgs.nixlore.dev>
In-Reply-To: <460074@nixpkgs.nixlore.dev>
References: <460074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460074#issuecomment-3508508515
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably need to add  `__darwinAllowLocalNetworking = true;` to fix the darwin build failures
