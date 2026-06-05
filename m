From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.4.6 -> 1.4.7
Date: Fri, 05 Jun 2026 09:06:55 +0000
Message-ID: <527831.c4629887853@nixpkgs.nixlore.dev>
In-Reply-To: <527831@nixpkgs.nixlore.dev>
References: <527831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527831#issuecomment-4629887853
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

We can merge this over the one from the ryan bot since it has the addition of `structuredAttrs`.

> Fixes: https://github.com/NixOS/nixpkgs/issues/527155

The report is of a build failure in the stable channel, it should be backported. Although I could not reproduce the issue on 26.05.
