From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 09:10:00 +0000
Message-ID: <485123.c3870349824@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870349824
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't behave that way because it's fundamentally assuming that a thing that's listed as a desktop session is uwsm-startable, which is absolutely not a correct assumption. It should probably have its own directory like share/uwsm-compositors.
