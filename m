From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octaveFull: dumped core on undocking/moving widget
Date: Thu, 17 Sep 2026 12:06:37 +0000
Message-ID: <564121.c5714067997@nixpkgs.nixlore.dev>
In-Reply-To: <564121@nixpkgs.nixlore.dev>
References: <564121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564121#issuecomment-5714067997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to Qt6, which is possible only since the latest 11.3.0 Octave release, is done in:

- https://github.com/NixOS/nixpkgs/pull/564194

And according to my tests I'm pretty sure it will help you. Please review it 🙏 .
