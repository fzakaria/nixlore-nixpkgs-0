From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Drop pidfile
Date: Thu, 16 Jul 2026 23:25:19 +0000
Message-ID: <542469.c4997444263@nixpkgs.nixlore.dev>
In-Reply-To: <542469@nixpkgs.nixlore.dev>
References: <542469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542469#issuecomment-4997444263
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a particular reason we need a pid given that `systemd` runs the process in the foreground and has no use for the pid file? could we simply drop this `-P` flag?
