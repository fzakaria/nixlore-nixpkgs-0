From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Fri, 05 Dec 2025 19:58:06 +0000
Message-ID: <464965.c3618393289@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3618393289
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it looks like i was applying the diff incorrectly :clown_face: 
I'm now getting the same error as @khaneliman, with these logs:
`$ journalctl -p 3 `
```
citrix-selfservice[1952971]: Failed to connect with logd.
citrix-selfservice[1952971]: Failed to extract Base64 string from arguments
citrix-wfica[1952979]: Failed to connect with logd.
citrix-wfica[1952979]: Failed to connect with logd.
citrix-selfservice[1952971]: Failed to connect with logd.
systemd-coredump[1952998]: [🡕] Process 1952971 (.selfservice-wr) of user 1000 terminated abnormally without generating a coredump.
```
