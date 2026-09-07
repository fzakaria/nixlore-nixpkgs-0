From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: cannot sign in
Date: Mon, 07 Sep 2026 15:06:43 +0000
Message-ID: <550217.c5572559312@nixpkgs.nixlore.dev>
In-Reply-To: <550217@nixpkgs.nixlore.dev>
References: <550217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550217#issuecomment-5572559312
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I just remembered that my `extraProfiles` tooling _isn't_ an upstream nixpkgs thing. Basically, it's just stored in a profile that's not the normal system profile. This one in particular is configured with a limit of one so I'm not storing redundant firefoxes for each of my system profiles. It shouldn't affect things.
