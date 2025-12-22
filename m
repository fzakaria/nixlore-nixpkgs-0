From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2mod_cli: 1.3.3.1 -> 1.3.3
Date: Mon, 22 Dec 2025 17:41:05 +0000
Message-ID: <473111.c3683101171@nixpkgs.nixlore.dev>
In-Reply-To: <473111@nixpkgs.nixlore.dev>
References: <473111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473111#issuecomment-3683101171
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not clear to me why CI is failing here...

GHA are fragile for big repos (I've seen the checkout job failing a couple times, we can't do much about it).
Restarting the job like now usually fixes it, you can force push to trigger a restart when you encounter similar issues next time.
