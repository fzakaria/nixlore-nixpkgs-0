From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Fri, 08 May 2026 08:55:47 +0000
Message-ID: <501463.c4405099070@nixpkgs.nixlore.dev>
In-Reply-To: <501463@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#issuecomment-4405099070
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to post this in matrix to get it merged, but I thought of one more thing :). 

`webuiPasswordFile` makes it that the user most likely also need to use `serverConfig`. If they don't use `serverConfig` all settings will be reset on startup, as an empty `serverConfig`, with hashed password, is written on service start.

Working with an existing config and injecting the hashed password is more trouble than it's worth. But adding a small note in the `webuiPasswordFile` option might be nice.
