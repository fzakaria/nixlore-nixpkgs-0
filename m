From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Tue, 15 Sep 2026 01:37:55 +0000
Message-ID: <543078.c5673354178@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-5673354178
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there may be some dragons there because of the way I build up abstractions that are expressive enough for later expansion of display types and exporters

Yeah, I keep getting bogged down in this code. I spent several hours reading commits today, and didn't make it very far. I wonder if this PR would be more digestible if you had hardcoded assumptions at first (only supporting x11 vnc with one specific viewer), and started to break those assumptions down in subsequent PRs. Note: this is not me asking you to make this change, just thinking out loud.
