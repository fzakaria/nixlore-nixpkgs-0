From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp: cpu controller for cgroup2 missing, cpu controller not available from start
Date: Sun, 30 Aug 2026 13:27:59 +0000
Message-ID: <548648.c5468969348@nixpkgs.nixlore.dev>
In-Reply-To: <548648@nixpkgs.nixlore.dev>
References: <548648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548648#issuecomment-5468969348
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.373] [error] add_pid_to_cgroup: cgroup error: couldn't add task to cgroup /sys/>
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.373] [error] add_pid_to_cgroup: cgroup error: couldn't add task to cgroup /sys/>
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.373] [error] add_pid_to_cgroup: cgroup error: couldn't add task to cgroup /sys/>
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.373] [error] add_pid_to_cgroup: cgroup error: couldn't add task to cgroup /sys/>
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.374] [error] add_pid_to_cgroup: cgroup error: couldn't add task to cgroup /sys/>
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.374] [error] add_pid_to_cgroup: cgroup error: couldn't add task to cgroup /sys/>
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.376] [error] add_pid_to_cgroup: cgroup error: couldn't add task to cgroup /sys/>
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.464] [warning] cgroup cpu80 already exists, ignoring.
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.464] [warning] cgroup cpu85 already exists, ignoring.
Aug 30 18:56:23 Ainz-NIX ananicy-cpp[11637]: [2026-08-30 18:56:23.464] [warning] cgroup cpu90 already exists, ignoring.
```

I tried your fix but this doesn't seem to work.

CC @rebizz @qweered
