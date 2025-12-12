From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: Add preCheckConfig
Date: Fri, 12 Dec 2025 20:20:03 +0000
Message-ID: <433539.c3648017981@nixpkgs.nixlore.dev>
In-Reply-To: <433539@nixpkgs.nixlore.dev>
References: <433539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433539#issuecomment-3648017981
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of merging this, because frigate configs are generally contain to contain secrets (e.g. mqtt and camera passwords) which should be environment variables. I've tested this locally and it works great.

I'm concerned this stalled out due to bike-shedding. Thoughts?
