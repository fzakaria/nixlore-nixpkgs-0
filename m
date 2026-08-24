From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kaidan: 0.14.0 -> 0.16.0
Date: Mon, 24 Aug 2026 15:37:34 +0000
Message-ID: <495112.c5397586746@nixpkgs.nixlore.dev>
In-Reply-To: <495112@nixpkgs.nixlore.dev>
References: <495112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495112#issuecomment-5397586746
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately not. I tried to work around this by just waiting, but now I'm hitting a new issue where adding a contact does not work and just hangs:

I believe this was happening because when adding a new contact you no longer can send a greeting message, yet the test was still doing this.

In any case, the test is working, now.
