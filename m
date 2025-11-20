From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: Set default data directory for MySQL
Date: Thu, 20 Nov 2025 22:40:31 +0000
Message-ID: <461079.c3560435938@nixpkgs.nixlore.dev>
In-Reply-To: <461079@nixpkgs.nixlore.dev>
References: <461079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461079#issuecomment-3560435938
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first checkout you git branch localy ... @raj-magesh 

if you need help witj that there is a lot of videos/documentation online ...

i then would recomend you lern git to be used via the comand-line interface right from the start ... makes it easyer for you later on ;)

and for this pullbif you have the branch checked out just do:
1. remove last two unessesary commits:
    `git reset --hard HEAD~2`
2. rewrite the commit message:
    `git commit --amend`
    a text editor should open ... change the commit message in them and close

then if you are sure it worked (can be checked via `git log`

force push `git push -f`
