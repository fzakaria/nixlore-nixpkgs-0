From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: warn for passthru.overrideModAttrs lost after overriding
Date: Thu, 28 Aug 2025 21:15:53 +0000
Message-ID: <434546.c3234962083@nixpkgs.nixlore.dev>
In-Reply-To: <434546@nixpkgs.nixlore.dev>
References: <434546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434546#issuecomment-3234962083
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `passthru = [ ];`

Assuming this is actually `passthru = { };` -- the other one throws an eval error.
