From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polycule: init at 0.3.4
Date: Thu, 19 Mar 2026 12:36:39 +0000
Message-ID: <466070.c4089839471@nixpkgs.nixlore.dev>
In-Reply-To: <466070@nixpkgs.nixlore.dev>
References: <466070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466070#issuecomment-4089839471
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haylinmoore yeah, I might as well mark it as ready. It wasn't a priority to me because interest in this package seems to be limited.
Only remaining thing I wanted to look at is reducing the buildInputs, I added some libraries that were mentioned as "not found" otherwise in the build process, but apparently they're superfluous in the end.
