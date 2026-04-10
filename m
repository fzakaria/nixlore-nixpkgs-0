From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Fri, 10 Apr 2026 12:23:17 +0000
Message-ID: <507754.c4223708634@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4223708634
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build, but I'll revert the libtool fix, ar works fine.

Until we can find the person who designed this workflow, it's hard to say which assumptions are faulty on our side (as we are following the given ones imo)

▰▰▰▰▰
Miles Wirth 🙃

> From: Evgeny Khudoba ***@***.***>
> Sent: 10 April 2026 01:39
> To: NixOS/nixpkgs ***@***.***>
> Cc: Miles Wirht ***@***.***>, Mention ***@***.***>
> Subject: Re: [NixOS/nixpkgs] handy: init at 0.8.8 (PR #507754)

>xilec left a comment (NixOS/nixpkgs#507754)
>
>@philocalyst
>
>> Don't know why CI is failing now because it builds on my machine :(
>
>What command are you using to build on your Mac? (`nix-build`, `nix build .#handy`, `cargo tauri build`, something else?)
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4222279373
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
