From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ddgs: 9.16.0 -> 9.16.1
Date: Fri, 30 Oct 2026 16:33:59 +0000
Message-ID: <580869.c6527963360@nixpkgs.nixlore.dev>
In-Reply-To: <580869@nixpkgs.nixlore.dev>
References: <580869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580869#issuecomment-6527963360
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  python3.14-ddgs> Traceback (most recent call last):
  python3.14-ddgs>   File "{{storeDir}}/bin/.ddgs-wrapped", line 6, in <module>
  python3.14-ddgs>     from ddgs.cli import safe_entry_point
  python3.14-ddgs>   File "{{storeDir}}/lib/python3.14/site-packages/ddgs/cli.py", line 21, in <module>
  python3.14-ddgs>     _PID_FILE = Path.home() / ".cache" / "ddgs" / "api.pid"
  python3.14-ddgs>                 ~~~~~~~~~^^
  python3.14-ddgs>   File "{{storeDir}}/lib/python3.14/pathlib/__init__.py", line 1261, in home
  python3.14-ddgs>     raise RuntimeError("Could not determine home directory.")
  python3.14-ddgs> RuntimeError: Could not determine home directory.

```
