From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 13:39:13 +0000
Message-ID: <463121.c3552766557@nixpkgs.nixlore.dev>
In-Reply-To: <463121@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121#issuecomment-3552766557
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It now pulls in a binaryNativeCode dep librusty_v8

nixpkgs does not flag this by default. If this is a concern for you, set `config.allowNonSourcePredicate` accordingly, then you would get an eval error with the default `yt-dlp`, which you can then override/overlay accordingly to disable yt support.
