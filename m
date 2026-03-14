From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.18.1 -> 1.19.2, fix 2 CVEs
Date: Sat, 14 Mar 2026 09:28:20 +0000
Message-ID: <499542.c4060151651@nixpkgs.nixlore.dev>
In-Reply-To: <499542@nixpkgs.nixlore.dev>
References: <499542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499542#issuecomment-4060151651
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing @bachp. For now I downgraded the cryptomator fuse adapter to quickly fix it. I tried injecting fuse in various ways without luck. It was first broken in 6.0.0, I don't see anything related in the changelog: https://github.com/cryptomator/fuse-nio-adapter/releases/tag/6.0.0.
