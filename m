From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: 0.12.0 -> 0.13.0
Date: Sun, 07 Sep 2025 08:13:52 +0000
Message-ID: <440811.c3263579316@nixpkgs.nixlore.dev>
In-Reply-To: <440811@nixpkgs.nixlore.dev>
References: <440811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440811#issuecomment-3263579316
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly off-topic: if anyone else is configuring rnote with with dconf, probably you need to move your `engine-config.document` entry to `document-config-preset`: https://github.com/gepbird/dotfiles/commit/23027bb37d3dda91ee5e6c96488eb8b2718eec80
