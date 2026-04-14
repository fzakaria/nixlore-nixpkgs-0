From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] bookstack: 25.11.6 -> 25.12.3
Date: Tue, 14 Apr 2026 10:02:36 +0000
Message-ID: <486210.c4243027905@nixpkgs.nixlore.dev>
In-Reply-To: <486210@nixpkgs.nixlore.dev>
References: <486210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486210#issuecomment-4243027905
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d02814078a4f93d68ab6403854816367c4a517c4 is the first bad commit
```
commit d02814078a4f93d68ab6403854816367c4a517c4 (HEAD)
Author: Pol Dellaiera <pol.dellaiera@protonmail.com>
Date:   Sat Dec 13 17:35:27 2025 +0100

    bookstack: update `vendorHash`

    (cherry picked from commit ee566476c133e4fd35500ce846dd80b40d1b2be4)

 pkgs/by-name/bo/bookstack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```
I guess some internal php tooling change broke this.
