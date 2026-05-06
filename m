From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: bump syncrepl test sleep timeouts
Date: Wed, 06 May 2026 19:17:52 +0000
Message-ID: <513765.c4391162941@nixpkgs.nixlore.dev>
In-Reply-To: <513765@nixpkgs.nixlore.dev>
References: <513765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513765#issuecomment-4391162941
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. Building openldap directly from this branch on an AMD Ryzen 7 9800 X3D also fails on test 17, syncrepl, despite the 15s sleep time, with very low CPU usage. The test doesn't seem flaky for me - it just flatly will not pass (granted I've only ran it ~5 times). I even tried setting `$SLEEP1`/`$SLEEP2` to an unreasonable `60`/`120` and I still get a fail.

I agree that there's likely something more than the slower architecture at play.
