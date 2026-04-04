From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 04 Apr 2026 03:14:20 +0000
Message-ID: <503451.c4186149531@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#issuecomment-4186149531
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason for the wrapper to be outside of the main build process (e.g. needs network)? It make the build process more complex and should be properly documented in this case (why it should exist separately)

Everything initial besides the changes we've made so far was taken from version 5, which looks like it also was just following the older versions. I'll play around with getting things more consolidated, I think that would be for the best as well
