From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Wed, 15 Oct 2025 19:13:51 +0000
Message-ID: <449198.c3407907544@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3407907544
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it might not be actually. @senorsmile, but it just sounded very much like it. I got excited that other people were having the same issue, and got carried away :p

@senorsmile can you provide the full backtrace of the crash? I ideally the output of backtrace from gdb.

Ensure gdb is in your path, then
```
$ coredumpctl list
$ coredumpctl debug <id>
# should be in gdb now
$ bt
```
Or something like that.
