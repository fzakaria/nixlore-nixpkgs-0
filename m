From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Tue, 08 Sep 2026 17:28:10 +0000
Message-ID: <558714.c5589191002@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-5589191002
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For multimedia packages especially, “does it build” isn’t always enough silent library changes can cause playback and functionality regressions that only show up at runtime.

Don’t get me wrong, r-ryantm is wonderful. I just want to make sure we’re on the same page that we should still be doing basic testing and keeping an eye on updates. I’m not suggesting we manually test everything, just that we treat runtime regressions as something we actively watch for

I’d be happy to be added as a co-maintainer.
