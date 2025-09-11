From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock, i3status: enable separateDebugInfo (for symbols/sources in gdb)
Date: Thu, 11 Sep 2025 18:20:32 +0000
Message-ID: <440916.c3282150843@nixpkgs.nixlore.dev>
In-Reply-To: <440916@nixpkgs.nixlore.dev>
References: <440916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440916#issuecomment-3282150843
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are these needed for distribution?

I don’t understand the question. Having debug symbols available makes it possible to understand crashes and step through the program. As debug symbols are shipped in a separate output, the data transferred to the user does not get any larger.

In my mind, having debug symbols is always a plus. Why wouldn’t we turn them on?
