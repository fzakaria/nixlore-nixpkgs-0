From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Wed, 30 Sep 2026 18:12:47 +0000
Message-ID: <471466.c5917021210@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-5917021210
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tend to introduce an explicit option for `worker_processes` with default `auto`. `default_server` is more hard IMO. I don't think we should require anyone to explicitly set one. @ma27 do you have opinions on this?
