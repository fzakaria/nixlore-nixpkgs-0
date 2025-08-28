From: "amuttsch" <amuttsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_healthchecks_3.9_=E2=86=92_3.11?=
Date: Thu, 28 Aug 2025 21:45:17 +0000
Message-ID: <437520.c3235030486@nixpkgs.nixlore.dev>
In-Reply-To: <437520@nixpkgs.nixlore.dev>
References: <437520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437520#issuecomment-3235030486
X-GitHub-Login: amuttsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool thanks!

I had a look and I managed to checkout, build and run the tests for the updated version of healthcheck. I got an error for the `subtest: Manage script works`, but I can't figure out what is wrong. The test itself looks good, when I build healthcheck locally the shell works fine too. Unfortunately, the test doesn't seem to log anything useful.

How can I install the new version on my system to figure out what the issue is or debug the test itself?

I'm not quite sure, but maybe `healthchecks-manage` has to be build and updated as well?
