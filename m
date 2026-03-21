From: "artsiomkaltovich" <artsiomkaltovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Installation of system with specified root password but with user with no password lead to inability to use sudo in a system
Date: Sat, 21 Mar 2026 11:51:06 +0000
Message-ID: <501702.c4103177707@nixpkgs.nixlore.dev>
In-Reply-To: <501702@nixpkgs.nixlore.dev>
References: <501702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501702#issuecomment-4103177707
X-GitHub-Login: artsiomkaltovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @IncredibleLaser thank you your answer.

The problem is that sudo still requires some password even if user profile doesn't have any.
And it doesn't accept neither empty nor root password, if fact you are totally incapable to use sudo command in this case.
