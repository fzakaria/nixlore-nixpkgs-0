From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss: Unable to update feeds
Date: Tue, 06 Oct 2026 22:11:52 +0000
Message-ID: <571043.c6026393499@nixpkgs.nixlore.dev>
In-Reply-To: <571043@nixpkgs.nixlore.dev>
References: <571043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571043#issuecomment-6026393499
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @Peronia 

i debugged it and its a very clear message i missed in the release notes:

> Disallow access to local networks such as 127.0.0.1 by default, for security reasons

But the good news. At least i know the env-var to fix it. I will work on it
