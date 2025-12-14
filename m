From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Don't launch after installed
Date: Sun, 14 Dec 2025 14:39:35 +0000
Message-ID: <466962.c3651254476@nixpkgs.nixlore.dev>
In-Reply-To: <466962@nixpkgs.nixlore.dev>
References: <466962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466962#issuecomment-3651254476
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `bwrap: setting up uid map: Permission denied`

Likely you have `sysctl user.max_user_namespaces=0`, which prevents Bubblewrap from working. This is a host system issue, not a Nixpkgs issue.
