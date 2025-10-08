From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Wed, 08 Oct 2025 11:32:37 +0000
Message-ID: <426290.r3314392918@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#pullrequestreview-3314392918
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I will write some release notes in a bit. It would be great if you could add an assert or something, so users of the former way get notified without reading them. I've looked through the packages on upstream and no package definition does something with the directory `etc/depmod.d`. So if there are any users, then their work is downstream and probably use it consciously.

Also, please add a little example in the commit message on how the new option is used.

Thank you!
