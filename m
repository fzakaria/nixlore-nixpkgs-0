From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add withJava option
Date: Fri, 19 Sep 2025 13:44:55 +0000
Message-ID: <443258.r3244945830@nixpkgs.nixlore.dev>
In-Reply-To: <443258@nixpkgs.nixlore.dev>
References: <443258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443258#pullrequestreview-3244945830
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To be frank, you don't save much disk space with this, but it's a thing that can be done.

- NAR size of `libreoffice-fresh-unwrapped` both with and without java is 1.41 GiB
- Closure size, wrapped, `withJava`: 2.62 GiB
- Closure size, wrapped, `!withJava`: 2.53 GiB
- Delta: ~92.16 MiB (3.44%), or approx. the added size of the JRE

So if that is worth it to you, go right ahead 😅

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
