From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: remove pkexec setuid wrapper
Date: Tue, 03 Feb 2026 21:59:18 +0000
Message-ID: <485657.c3843898318@nixpkgs.nixlore.dev>
In-Reply-To: <485657@nixpkgs.nixlore.dev>
References: <485657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485657#issuecomment-3843898318
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkexec` does still require setuid it seems, but its not part of freedesktop as far as i can tell (only part of the polkit package). as far as i can tell nothing on my system atleast actually tries to call it, so ig the middle ground might be to have the wrapper disabled by default
