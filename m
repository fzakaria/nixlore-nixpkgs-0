From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: init at 0.4.1
Date: Fri, 13 Feb 2026 11:34:53 +0000
Message-ID: <490084.c3896709014@nixpkgs.nixlore.dev>
In-Reply-To: <490084@nixpkgs.nixlore.dev>
References: <490084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490084#issuecomment-3896709014
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it on MacBook Pro M3 - works like charm:

```
fabiankammel at Fabians-MacBook-Pro in ~/Code/nono
› nono shell --allow-cwd --net-block

  ▄█▄   nono v0.4.1
 ▀▄^▄▀  - The opposite of yolo

Capabilities:
  Filesystem:
    /Users/fabiankammel/Code/nono [read] (dir)
  Network:
    outbound: blocked

Exit the shell with Ctrl-D or 'exit'.

Applying Kernel sandbox protections.
Sandbox active. Restrictions are now in effect.

zsh: locking failed for /Users/fabiankammel/.zsh_history: operation not permitted: reading anyway
fabiankammel@Fabians-MacBook-Pro nono % ls -la
total 0
drwxr-xr-x   2 fabiankammel  staff    64 Feb 13 12:27 .
drwxr-xr-x@ 62 fabiankammel  staff  1984 Feb 13 12:27 ..
fabiankammel@Fabians-MacBook-Pro nono % curl google.com
curl: (6) Could not resolve host: google.com
fabiankammel@Fabians-MacBook-Pro nono % curl 8.8.8.8
curl: (7) Failed to connect to 8.8.8.8 port 80 after 2 ms: Couldn't connect to server
fabiankammel@Fabians-MacBook-Pro nono %
```
