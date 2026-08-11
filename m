From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Tue, 11 Aug 2026 13:41:34 +0000
Message-ID: <427723.r4906843386@nixpkgs.nixlore.dev>
In-Reply-To: <427723@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#pullrequestreview-4906843386
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For now env var raw to the command seems like the only option.
We can throw escapeShellArgs on in the future and put a breaking change warning once p2pool can read from env or a config file or something

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
