From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Thu, 16 Apr 2026 07:23:42 +0000
Message-ID: <510296.c4258141936@nixpkgs.nixlore.dev>
In-Reply-To: <510296@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#issuecomment-4258141936
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe you could do a `if stdenv.hostPlatform.isDarwin then "<hash for darwin>" else "normal hash"`
