From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Username "else" is invalid - unexpected ELSE in config parsing
Date: Sun, 12 Apr 2026 19:32:16 +0000
Message-ID: <509356.c4232624576@nixpkgs.nixlore.dev>
In-Reply-To: <509356@nixpkgs.nixlore.dev>
References: <509356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509356#issuecomment-4232624576
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `else` is a keyword in the language, you'd have to quote it:

`users.users."else"`
