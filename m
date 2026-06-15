From: "cielavenir" <cielavenir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make PATH have colon only when extraPath is set
Date: Mon, 15 Jun 2026 02:30:11 +0000
Message-ID: <530305.c4704006455@nixpkgs.nixlore.dev>
In-Reply-To: <530305@nixpkgs.nixlore.dev>
References: <530305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530305#issuecomment-4704006455
X-GitHub-Login: cielavenir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `${"extraPath:+:$extraPath"}`

This clearly instructs that handling whole string, not bash substitution.

> claude told me we can use bash syntax

It seems like **Claude told a lie to me, which means I cannot fix this on my own.**

I have to close this pull request. Meanwhile I will be glad if you can fix https://github.com/NixOS/nixpkgs/issues/530304 using another approach.
