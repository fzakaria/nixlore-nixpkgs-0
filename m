From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: enable apcu per default
Date: Wed, 07 Jan 2026 18:23:39 +0000
Message-ID: <476386.c3720164978@nixpkgs.nixlore.dev>
In-Reply-To: <476386@nixpkgs.nixlore.dev>
References: <476386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476386#issuecomment-3720164978
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve tested this PR by pointing my server flake to this branch and remove my custom stuff related to this. I can reach 67 page per second. And with upstream nixpkgs, I reach... 10 page per second but 30-40% CPU usage? My benchmark are definitely not very accurate, thought this PR still appear to double the CPU performance.
