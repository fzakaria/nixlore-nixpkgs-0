From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Wed, 29 Apr 2026 14:44:22 +0000
Message-ID: <513610.c4344797700@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4344797700
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the opposite of a footgun, it's removing a footgun. Right now, if I serialize a string to TOML, the TOML deserializes to exactly the same string – whether the original string had backslashes, control sequences, or not. Before this change, I had to double-escape the string.
