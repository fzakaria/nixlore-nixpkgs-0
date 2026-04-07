From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Tue, 07 Apr 2026 09:49:09 +0000
Message-ID: <507286.c4198096418@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4198096418
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JuneStepp
I patched `builtins.open` and `io.open` to handle writes in the user_files directory similar to `config.json`, and no longer made anki-contanki write to disk.

I briefly tested it on my machine without any problems, but I'm not sure if there are larger ramifications from patching `builtins.open` and `io.open`
