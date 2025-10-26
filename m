From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: low-hanging fruits / cleanups
Date: Sun, 26 Oct 2025 12:35:04 +0000
Message-ID: <448835.c3448479626@nixpkgs.nixlore.dev>
In-Reply-To: <448835@nixpkgs.nixlore.dev>
References: <448835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448835#issuecomment-3448479626
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think I removed the fix for this by accident during one of the rebases.

I'm currently testing a different fix (this is an indicatort that `system.build.kernel.config` is kinda public API, so this attribute should get back the capabilities it had before).
