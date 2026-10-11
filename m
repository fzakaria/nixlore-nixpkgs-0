From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glances: add option for password file
Date: Sun, 11 Oct 2026 08:42:48 +0000
Message-ID: <572524.c6107239913@nixpkgs.nixlore.dev>
In-Reply-To: <572524@nixpkgs.nixlore.dev>
References: <572524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572524#issuecomment-6107239913
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried implementing it in https://github.com/NixOS/nixpkgs/pull/572617 .

It's not exactly what you suggested though: `--password` takes no value (it only triggers an interactive prompt) and passing the password as a command-line argument would leak it through `/proc/<pid>/cmdline` anyway.

Let me know what you think 🙂 .
