From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Feature Request: NixOS test `testScript` in a separate file
Date: Mon, 20 Jul 2026 09:31:25 +0000
Message-ID: <537565.c5020760359@nixpkgs.nixlore.dev>
In-Reply-To: <537565@nixpkgs.nixlore.dev>
References: <537565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537565#issuecomment-5020760359
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right.  `builtins.readFile` allows moving the currently injected body into a `.py`  file, but it does not make it to a importable, or typecheck-able python module. So my suggestion does not cover that part of your request. Thanks for clarifying.
