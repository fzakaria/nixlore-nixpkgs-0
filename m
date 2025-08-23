From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Sat, 23 Aug 2025 22:12:19 +0000
Message-ID: <434721.c3217444751@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#issuecomment-3217444751
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. @martinetd 
Please review my WIP. 
- I've disabled the check until we patch the script
- Package builds but does not execute. See below

There's something confusing about how the linking in the makeWrapper happens. It links lib to the current directory, which causes a conflict with the repo's lib dir. How was that even working before? :)
