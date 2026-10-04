From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkslides: init at 2.0.21
Date: Sun, 04 Oct 2026 21:35:42 +0000
Message-ID: <568383.rc4179416101@nixpkgs.nixlore.dev>
In-Reply-To: <568383.rc4148083357@nixpkgs.nixlore.dev>
References: <568383@nixpkgs.nixlore.dev> <568383.rc4148083357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568383#discussion_r4179416101
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix

If all upstream tests fail then we can disable them. Shouldn't we still keep `pythonImportsCheck` though, it doesn't depend on value of [doCheck](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck).
