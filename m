From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 23 Mar 2026 08:42:11 +0000
Message-ID: <502320.c4108921507@nixpkgs.nixlore.dev>
In-Reply-To: <502320@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#issuecomment-4108921507
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ ./result/bin/tinkey
> Exception in thread "main" java.lang.NoClassDefFoundError: java/util/logging/Logger

It was a change to jre_minimal. I messed up the rebuild and didn't see when i tested.
