From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Sun, 09 Jun 2024 23:47:55 +0000
Message-ID: <315574.c2156881879@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2156881879
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @purepani
> 
> > The fix is no longer working for me, so I have no clue what is happening...
> 
> Some packages might have been cached, so the CLI wouldn’t make any requests. That’s what I have seen on my machine at least. Only renaming the distro worked for me, setting aforementioned variable did nothing.

I am reasonably certain I attempted to build using dotnet, it failed, and I then set the environment variable and it worked; though it was a week ago, so I may be misremembering.
