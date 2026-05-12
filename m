From: "andrinoff" <andrinoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matcha: init at 0.37.0
Date: Tue, 12 May 2026 05:06:58 +0000
Message-ID: <518988.c4427502482@nixpkgs.nixlore.dev>
In-Reply-To: <518988@nixpkgs.nixlore.dev>
References: <518988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518988#issuecomment-4427502482
X-GitHub-Login: andrinoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andrinoff No need to add bots to the maintainers list.
> 
> 
> 
> The derivation lgtm overall, but it adds several binaries which appear to be demos into the final store path. Is this intentional/required?
> 
> 
> 
> ```
> 
> result
> 
> └── bin
> 
>     ├── email_view
> 
>     ├── inbox_view
> 
>     ├── matcha
> 
>     └── threading_demo
> 
> ```

hmm.. it doesn't build like that outside of nix. These are demo binaries for screenshots. Is there a `.gitignore` for nix?
