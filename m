From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Fri, 13 Feb 2026 01:10:52 +0000
Message-ID: <485285.r3794284822@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#pullrequestreview-3794284822
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the longer delay.

Diff looks mostly good, I didn't find any major problem, only some small suggestions/questions.

I'm using your `container.nix`, can you give instructions on how to test this in the app? Possibly it's a user error, but this doesn't work for me, I didn't dive into the actual error:

https://github.com/user-attachments/assets/00c20055-dbad-41bf-a133-3ffb13886a0d

CC @K900 as the maintainer of the tests.

Unrelated to this PR but I just noticed that the module doesn't have maintainers and the test has only one. (In an other or this PR) can you add me and if you want yourself to these?
