From: "eldios" <eldios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Emanuele 'Lele' Calo to maintainer list
Date: Tue, 09 Dec 2025 18:10:04 +0000
Message-ID: <469131.c3633589562@nixpkgs.nixlore.dev>
In-Reply-To: <469131@nixpkgs.nixlore.dev>
References: <469131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469131#issuecomment-3633589562
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I guess I have to start somewhere 😅

I'm starting with that package cause I use it, but I'd be happy to help
with other packages too obv

Let me know what's the preference, I can do both ways.

On Tue, Dec 9, 2025, 10:49 Fernando Rodrigues ***@***.***>
wrote:

> ***@***.**** requested changes on this pull request.
>
> Thanks for the PR.
>
> Generally speaking, maintainers in Nixpkgs are expected to... maintain
> Nixpkgs. If you're solely adding your maintainer entry just to use it in a
> third-party project, you would be better served by adding your information
> to the third-party flake inline, like so:
>
> stdenv.mkDerivation {
>   /* ... */
>   meta.maintainers = [ {  email = ***@***.***"; github = "eldios"; githubId = 483767; name = "Emanuele 'Lele' Calo"; }];}
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/469131#pullrequestreview-3556440981>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWDN3VOQGVJEINE53JLU34A2LJPAVCNFSM6AAAAACON4TQD6VHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZTKNJWGQ2DAOJYGE>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
