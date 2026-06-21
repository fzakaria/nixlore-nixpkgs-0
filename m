From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Sun, 21 Jun 2026 21:29:34 +0000
Message-ID: <533115.c4763344952@nixpkgs.nixlore.dev>
In-Reply-To: <533115@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#issuecomment-4763344952
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze These reports (python313Packages, python314Packages, it’s the same for CI) makes me think of https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3445714120 Maybe this `disabled = pythonOlder "3.7";` should be kept? But it’s not related to the darwin failures. And the package seems to work just fine with older Python. It was just set to this boundary on PyPi.
