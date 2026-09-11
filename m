From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Fri, 11 Sep 2026 08:15:34 +0000
Message-ID: <562003.c5631493203@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-5631493203
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Semi-related to the above, should system76-scheduler be also enabled by default? It is what upstream uses and it does have integration with the rest of the cosmic ecosystem

Probably, I would say to also add that and make a release not for that.
It also would probably need a bump to this commit:
https://github.com/pop-os/system76-scheduler/commit/8651bbf74bcfc8a46443b30199b380e12defa97e
