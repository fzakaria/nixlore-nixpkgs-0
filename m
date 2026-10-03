From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 11:23:44 +0000
Message-ID: <569726.c5968690209@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5968690209
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of Lua that LuaJIT supports is a complicated question, honestly (it is in-between 5.1 and 5.2 but 5.1-targeting code should work, I would say)

If we end up dropping `lua` and `lua5` unversioned, maybe it is for the better. Package changes should presumably be no-rebuild if the dependents are pinned to what they use anyway.
