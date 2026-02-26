From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.6.3 -> 4.6.4
Date: Thu, 26 Feb 2026 17:52:57 +0000
Message-ID: <494377.c3968223472@nixpkgs.nixlore.dev>
In-Reply-To: <494377@nixpkgs.nixlore.dev>
References: <494377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494377#issuecomment-3968223472
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, backporting depends on https://github.com/NixOS/nixpkgs/pull/476463, which unfortunately also adds warnAlias for wireshark at the same time as moving to by-name (so it's not suitable for the stable branch as is).

If we want to keep cherry-picking, the wireshark warnAlias should be replaced with a non-warning alias on unstable first.
