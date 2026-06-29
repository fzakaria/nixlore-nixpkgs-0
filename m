From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use nix-shell shebang and npm registry in update script
Date: Mon, 29 Jun 2026 07:58:56 +0000
Message-ID: <536298.c4830221362@nixpkgs.nixlore.dev>
In-Reply-To: <536298@nixpkgs.nixlore.dev>
References: <536298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536298#issuecomment-4830221362
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it's normal that the bot is taking some time. It doesn't operate push-based (i.e., generate a pr as soon as a new release has been tagged) but instead runs a package's update script periodically, so it can sometime take a few days.
