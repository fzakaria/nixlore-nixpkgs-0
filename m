From: "any1here" <any1here@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 150.0.1-1 -> 150.0.2-1
Date: Wed, 17 Jun 2026 16:41:38 +0000
Message-ID: <518061.c4732954680@nixpkgs.nixlore.dev>
In-Reply-To: <518061@nixpkgs.nixlore.dev>
References: <518061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518061#issuecomment-4732954680
X-GitHub-Login: any1here
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it not possible for this pref to go in any other file?

It needs to be read before it reads other config files.

Could you check if there is a `channel-prefs.js` in that same directory?

Which error do you get?
