From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add mysql-config dependency
Date: Thu, 12 Mar 2026 10:41:05 +0000
Message-ID: <498421.c4045699500@nixpkgs.nixlore.dev>
In-Reply-To: <498421@nixpkgs.nixlore.dev>
References: <498421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498421#issuecomment-4045699500
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it find the libmysqlclient libraries for the correct platform though?

For a native build, yes, but not for a cross-compiled build.

To overcome this, I have patched the configuration file directly when doing a cross build.
