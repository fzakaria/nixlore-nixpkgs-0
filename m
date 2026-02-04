From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud32: notify_push broken with sqlite
Date: Wed, 04 Feb 2026 06:07:53 +0000
Message-ID: <476262.c3845553913@nixpkgs.nixlore.dev>
In-Reply-To: <476262@nixpkgs.nixlore.dev>
References: <476262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476262#issuecomment-3845553913
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it says that other DBs are prefered - but there is no mention that this is unsupported. It says its supported for minimal instances - not testing only

Even on a single user instance you will run into problems eventually due to locking issues. Please don't use it ever, unless your developing Nextcloud itself or an app for it.
