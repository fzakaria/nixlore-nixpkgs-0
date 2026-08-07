From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier.services.default: init
Date: Fri, 07 Aug 2026 16:17:52 +0000
Message-ID: <476861.c5219453164@nixpkgs.nixlore.dev>
In-Reply-To: <476861@nixpkgs.nixlore.dev>
References: <476861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476861#issuecomment-5219453164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems there is no way to implement `sysctl` at the moment.

That is a bit out of scope for modular services. Those are intentionally smaller scope; they're not a replacement for system-wide configuration.

Service looks good. Thank you!
