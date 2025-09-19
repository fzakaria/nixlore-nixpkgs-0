From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: set CC env variable in wrapper
Date: Fri, 19 Sep 2025 20:27:33 +0000
Message-ID: <442368.c3313720501@nixpkgs.nixlore.dev>
In-Reply-To: <442368@nixpkgs.nixlore.dev>
References: <442368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442368#issuecomment-3313720501
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it works for the most basic cases but certainly won’t work when you have e.g. external dependencies, which I figure is the common case for cgo. (Though maybe the most common case is just NSS from libc?)

I’m basically ambivalent about whether to do this or not modulo the cross issue.
