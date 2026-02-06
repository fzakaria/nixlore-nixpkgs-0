From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncps: 0.8.3 -> 0.8.4
Date: Fri, 06 Feb 2026 08:30:10 +0000
Message-ID: <487531.c3858791581@nixpkgs.nixlore.dev>
In-Reply-To: <487531@nixpkgs.nixlore.dev>
References: <487531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487531#issuecomment-3858791581
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487531`
Commit: `2f4dd0bb6615188ac150b63d0f0aeb3043cef34d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncps

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- ncps

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ncps

---

Error logs: `x86_64-darwin`

ncps
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import socket; s=socket.socket(); s.bind((&quot;&quot;, 0)); print(s.getsockname()[1]); s.close()
                                      ~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import socket; s=socket.socket(); s.bind((&quot;&quot;, 0)); print(s.getsockname()[1]); s.close()
                                      ~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
⏳ Waiting for MinIO to be ready...
❌ MinIO failed to start
🛑 Stopping MinIO...
✅ MinIO stopped and cleaned up
🛑 Stopping MariaDB...
✅ MariaDB stopped and cleaned up
🛑 Stopping PostgreSQL...
✅ PostgreSQL stopped and cleaned up
🛑 Stopping Redis...
✅ Redis stopped and cleaned up</pre>

---

Error logs: `aarch64-darwin`

ncps
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import socket; s=socket.socket(); s.bind((&quot;&quot;, 0)); print(s.getsockname()[1]); s.close()
                                      ~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import socket; s=socket.socket(); s.bind((&quot;&quot;, 0)); print(s.getsockname()[1]); s.close()
                                      ~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
⏳ Waiting for MinIO to be ready...
❌ MinIO failed to start
🛑 Stopping MinIO...
✅ MinIO stopped and cleaned up
🛑 Stopping MariaDB...
✅ MariaDB stopped and cleaned up
🛑 Stopping PostgreSQL...
✅ PostgreSQL stopped and cleaned up
🛑 Stopping Redis...
✅ Redis stopped and cleaned up</pre>
