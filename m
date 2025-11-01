From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-connector-python: unpin cffi
Date: Sat, 01 Nov 2025 04:09:13 +0000
Message-ID: <457301.c3475735647@nixpkgs.nixlore.dev>
In-Reply-To: <457301@nixpkgs.nixlore.dev>
References: <457301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457301#issuecomment-3475735647
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457301`
Commit: `5317c870cc937e2e3700ba571d69972d0d769690`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- snowflake-cli
- snowflake-cli.dist

  :white_check_mark: 16 packages built:

- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python312Packages.snowflake-connector-python
- python312Packages.snowflake-connector-python.dist
- python312Packages.snowflake-core
- python312Packages.snowflake-core.dist
- python312Packages.snowflake-sqlalchemy
- python312Packages.snowflake-sqlalchemy.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-connector-python.dist
- python313Packages.snowflake-core
- python313Packages.snowflake-core.dist
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-sqlalchemy.dist

---

Error logs: `x86_64-linux`

snowflake-cli
<pre>  - Enter private key passphrase []:
  + Enter private key passphrase:
    Set the `PRIVATE_KEY_PASSPHRASE` environment variable before using the connection.
    ...
    &#x27;&#x27;&#x27;
FAILED tests/auth/test_auth.py::test_setup - assert &#x27;Create a new connection? [Y/n]: Y\nEnter connection name: keypairconnection\nEnter key length [2048]: 4096\nEnter output path [~/.ssh]: /build/tmp0n9yu5bp\nEnter private key passphrase: \n{\n    &quot;message&quot;: &quot;Setup completed.&quot;\n}\n&#x27; == &#x27;Create a new connection? [Y/n]: Y\nEnter connection name: keypairconnection\nEnter key length [2048]: 4096\nEnter output path [~/.ssh]: /build/tmp0n9yu5bp\nEnter private key passphrase []: \n{\n    &quot;message&quot;: &quot;Setup completed.&quot;\n}\n&#x27;

    Create a new connection? [Y/n]: Y
    Enter connection name: keypairconnection
    Enter key length [2048]: 4096
    Enter output path [~/.ssh]: /build/tmp0n9yu5bp
  - Enter private key passphrase []:
  ?                             ---
  + Enter private key passphrase:
    {
        &quot;message&quot;: &quot;Setup completed.&quot;
    }
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 14 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 10 failures !!!!!!!!!!!!
==== 14 failed, 3915 passed, 3 skipped, 67754 warnings in 175.08s (0:02:55) ====</pre>
