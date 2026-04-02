From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utfcpp,utf8cpp: duplicates of each other
Date: Thu, 02 Apr 2026 19:11:48 +0000
Message-ID: <505740.c4179938784@nixpkgs.nixlore.dev>
In-Reply-To: <505740@nixpkgs.nixlore.dev>
References: <505740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505740#issuecomment-4179938784
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow thanks for noticing this and notifying us! [According to repology](https://repology.org/project/utfcpp/information) (see list under _Package names_), the name `utfcpp` is pretty much as common as utf8cpp. It seems the `utf8cpp` expression has [existed for 6 years](https://github.com/NixOS/nixpkgs/commit/f6e102fc63d5c2794f37fb02434c2b3a94ff8595) before [I added mine 7 weeks ago](https://github.com/NixOS/nixpkgs/commit/19d2ddbaae51b4299c945b8d52e82ea02354d965). Here's a fix to this issue:

- https://github.com/NixOS/nixpkgs/pull/506096
