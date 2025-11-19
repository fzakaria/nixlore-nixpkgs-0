From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 14:22:59 +0000
Message-ID: <463121.c3552975532@nixpkgs.nixlore.dev>
In-Reply-To: <463121@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121#issuecomment-3552975532
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution would be to split the wrapper into its own package, which would allow overriding the wrapper without rebuilding the entire unwrapped package.
