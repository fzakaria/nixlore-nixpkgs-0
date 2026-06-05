From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Fri, 05 Jun 2026 21:19:08 +0000
Message-ID: <504873.c4635604679@nixpkgs.nixlore.dev>
In-Reply-To: <504873@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#issuecomment-4635604679
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're going to have to commit and push other changes anyway (see @andersk's comment), you should also adjust the commits while you're at it. Specifically, rather than having a commit to init at 0.2 and then a commit to change the version to 0.3, you should just have a `jai-jail: init at 0.3` commit. So in total you should have three commits instead of four.
