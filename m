From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: init at 1.0.0
Date: Wed, 30 Jul 2025 18:12:32 +0000
Message-ID: <429561.c3137368795@nixpkgs.nixlore.dev>
In-Reply-To: <429561@nixpkgs.nixlore.dev>
References: <429561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429561#issuecomment-3137368795
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see that its a dependency of something. That changes things.

We generally try to avoid adding leaf packages that won't be used by anyone, but since another package (and a very popular one at that) depends on it, this will probably be fine. Sorry for the confusion.
