From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: building takes forever
Date: Fri, 10 Oct 2025 17:38:31 +0000
Message-ID: <450617.c3391454729@nixpkgs.nixlore.dev>
In-Reply-To: <450617@nixpkgs.nixlore.dev>
References: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617#issuecomment-3391454729
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really doesn't help without further context and no this change in itself doesn't need to be backported **for this reason**, as a older version is on 25.05. If there is a feature based reason, yes, we can maybe backport it.

I'll close this issue for now, and we then see if the flaky build solves itself with the newer version. Hydra already has succeeding builds (https://hydra.nixos.org/job/nixpkgs/trunk/awscli2.x86_64-linux) with the new version.
