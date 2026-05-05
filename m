From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: authentik
Date: Tue, 05 May 2026 10:42:14 +0000
Message-ID: <516785.c4378504060@nixpkgs.nixlore.dev>
In-Reply-To: <516785@nixpkgs.nixlore.dev>
References: <516785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516785#issuecomment-4378504060
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cause is 2 python packages writing a generic docs file to the same path so when merged together for `authentik-django`'s build they clash.

Has this happened before between other python packages? Surely there must be some standard solution to this in nixpkgs?
