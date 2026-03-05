From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Thu, 05 Mar 2026 16:30:02 +0000
Message-ID: <496916.c4006310625@nixpkgs.nixlore.dev>
In-Reply-To: <496916@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#issuecomment-4006310625
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savyajha I think that would default to the `php` alias which is `php84`, no? Just tested to verify and indeed that is the case

I could do `php' ? php85` tho, if you think that is preferable than the current `let`-`in`.

EDIT: I see you had proposed that before you edited your message. Any reason for the edit?
