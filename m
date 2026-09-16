From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Wed, 16 Sep 2026 03:07:47 +0000
Message-ID: <558981.c5691444890@nixpkgs.nixlore.dev>
In-Reply-To: <558981@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#issuecomment-5691444890
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't that also the case before this PR?
If we assert that classes are nonempty we can improve the script so that it doesn't require _tmp.
