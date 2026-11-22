From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine-install-ng: init at 0.1.0
Date: Sun, 22 Nov 2026 05:32:12 +0000
Message-ID: <589509.c7074804592@nixpkgs.nixlore.dev>
In-Reply-To: <589509@nixpkgs.nixlore.dev>
References: <589509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589509#issuecomment-7074804592
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if we need an option to gate this new installer, IMO, if the tests pass, it's fine to enable this as the default. and remove the python installer altogether. Let it run on unstable for a while, no need to backport this.

Though I am curious what @programmerlexi and @lzcunt think.
