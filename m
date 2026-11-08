From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.27.2 -> 2.27.4
Date: Sun, 08 Nov 2026 18:14:17 +0000
Message-ID: <580775.c6725202589@nixpkgs.nixlore.dev>
In-Reply-To: <580775@nixpkgs.nixlore.dev>
References: <580775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580775#issuecomment-6725202589
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds: This package was already broken on Darwin (because it hardcodes `linux64`). I don't know how to fix this because because I don't have access to this platform.

So, maybe the best way forward is to remove Darwin from the list of supported platforms. This will not affect anyone, because the package was already broken on this platform.
