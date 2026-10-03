From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 15:05:32 +0000
Message-ID: <569726.c5970395753@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5970395753
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stuff like Neovim uses Lua for extensions that have full file access anyway. Security-wise, such cases are extremely different from the case where Lua is used for _sandboxed_ scripts. Cargo-cult security marking without any idea of threat model would be making things worse not better.

If upstream officially supports a fresher Lua, _then_ it might make sense to default to it.
