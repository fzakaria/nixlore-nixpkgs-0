From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bitwig-studio-beta: init at 6.2 Beta 1
Date: Thu, 10 Dec 2026 21:19:59 +0000
Message-ID: <600436.c7600796021@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436#issuecomment-7600796021
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210211959.BF_dN-o3UFGPt7YmPoPQoCujVwb_YjDU6YGOuEvtcXs@z>

I'm a fan of this, thanks @bfortz! I've had this in my mind for some time and was using an overlay here and there to test out beta versions myself. I'll do a more thorough review when I get home and free up after some evening activities.

I know we'll need to do some tweaking to `passthru.updateScript` since it doesn't list beta releases on https://bitwig.com/download which is how stable is scraping it.
