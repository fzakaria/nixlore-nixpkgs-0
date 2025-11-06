From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Thu, 06 Nov 2025 20:45:21 +0000
Message-ID: <455710.c3499325148@nixpkgs.nixlore.dev>
In-Reply-To: <455710@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#issuecomment-3499325148
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the diagnosis and root-cause analysis. So staging PRs that _don't_ have the property of touching `all-packages.nix` definitely won't get hit, and once we move even more to by-name, it'll get even better.
