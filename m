From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Fri, 27 Feb 2026 10:14:20 +0000
Message-ID: <315574.c3972007635@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-3972007635
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd 260 adds a new `FANCY_NAME=` field to `os-release` that supports Unicode

```

        * The os-release(5) gained a new field FANCY_NAME= that is similar
          to PRETTY_NAME= but may contain ANSI sequences such as Unicode
          emojis. The new field is also defined to NOT contain any version
          specification, providing better separation between the OS name
          and version.

          The systemd manager, systemd-hostnamed, and hostnamectl will now
          show FANCY_NAME= in preference to PRETTY_NAME=.
```

I think this means animals with Unicode are back on the menu for the next release!
