From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname-debian: domainname returns "(none)"
Date: Thu, 04 Dec 2025 16:12:11 +0000
Message-ID: <467857.c3613012946@nixpkgs.nixlore.dev>
In-Reply-To: <467857@nixpkgs.nixlore.dev>
References: <467857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467857#issuecomment-3613012946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dominname` is the same as `ypdomainname` and both state:

> This command can read or set the hostname or the NIS domainname.

I'm not sure what you need a NIS domain name for in 2025.

There is another issue that is about allowing the hostname to be a fqdn, see https://github.com/NixOS/nixpkgs/pull/465155
