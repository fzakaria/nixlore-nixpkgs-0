From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ergochat: Use Type=notify-reload
Date: Sun, 01 Mar 2026 07:39:58 +0000
Message-ID: <495455.c3979425743@nixpkgs.nixlore.dev>
In-Reply-To: <495455@nixpkgs.nixlore.dev>
References: <495455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495455#issuecomment-3979425743
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what was wrong before, but `reloadTriggers` worked for me, and `reloadIfChanged` didn't. Maybe that was the difference.
