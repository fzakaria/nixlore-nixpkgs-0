From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.21.1-1 -> 1.0.1-1
Date: Sat, 28 Feb 2026 19:20:04 +0000
Message-ID: <489222.c3977618223@nixpkgs.nixlore.dev>
In-Reply-To: <489222@nixpkgs.nixlore.dev>
References: <489222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489222#issuecomment-3977618223
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489222`
Commit: `198b91665611e4c8164958ae44b7d11f562531ee`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- mydumper
- mydumper.doc
- mydumper.man

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

mydumper
<pre>make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/myloader.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 48%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_common.c.o
[ 50%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_stream.c.o
[ 51%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_database.c.o
[ 53%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_table.c.o
[ 55%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_working_thread.c.o
[ 56%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_daemon_thread.c.o
[ 58%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_exec_command.c.o
[ 60%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_masquerade.c.o
[ 61%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_chunks.c.o
[ 65%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_write.c.o
[ 65%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_arguments.c.o
[ 66%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_integer_chunks.c.o
[ 68%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_partition_chunks.c.o
[ 70%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_file_handler.c.o
[ 71%] Building C object CMakeFiles/mydumper.dir/src/mydumper/mydumper_create_jobs.c.o
[ 73%] Linking C executable mydumper
[ 73%] Built target mydumper
make: *** [Makefile:136: all] Error 2</pre>
