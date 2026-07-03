From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailspring: no longer includes Mailspring.desktop
Date: Fri, 03 Jul 2026 12:32:22 +0000
Message-ID: <538021.c4876280775@nixpkgs.nixlore.dev>
In-Reply-To: <538021@nixpkgs.nixlore.dev>
References: <538021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538021#issuecomment-4876280775
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also a desktop file in the upstream source: https://github.com/Foundry376/Mailspring/blob/master/app/build/resources/linux/Mailspring.desktop.in

So one could probably just install that (it uses template vars, so a few `substituteInPlace` calls might be needed).
