From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: warn if wrappers are disabled and wrappers are defined
Date: Tue, 26 May 2026 14:21:18 +0000
Message-ID: <519464.c4544977629@nixpkgs.nixlore.dev>
In-Reply-To: <519464@nixpkgs.nixlore.dev>
References: <519464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519464#issuecomment-4544977629
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would you set this to false if you wanted some wrappers

Could you please describe a scenario where these wrappers could have any use? Besides, it is not so bad to require from users who use alongside `security.enableWrappers = false;` something like `security.wrappers = lib.mkForce {}`. Maybe the warning message could be improved though.

Thinking about this further, maybe `security.enableWrappers` option should be deleted altogether, in favor of `security.wrappers = lib.mkForce {}`.
