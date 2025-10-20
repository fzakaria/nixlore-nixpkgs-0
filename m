From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefect: 3.4.5 -> 3.4.24; python3Packages.prefect: init at 3.4.24
Date: Mon, 20 Oct 2025 18:13:27 +0000
Message-ID: <449048.c3423227157@nixpkgs.nixlore.dev>
In-Reply-To: <449048@nixpkgs.nixlore.dev>
References: <449048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449048#issuecomment-3423227157
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build OK

when I run `prefect --help` I see this error:
```
Traceback (most recent call last):
  File "/nix/store/3mvp9r4zzafz6ainyfa97jnmgy8rw5q7-prefect-3.4.24/bin/.prefect-wrapped", line 6, in <module>
    from prefect.cli import app
  File "/nix/store/3mvp9r4zzafz6ainyfa97jnmgy8rw5q7-prefect-3.4.24/lib/python3.13/site-packages/prefect/cli/__init__.py", line 21, in <module>
    import prefect.cli.experimental
  File "/nix/store/3mvp9r4zzafz6ainyfa97jnmgy8rw5q7-prefect-3.4.24/lib/python3.13/site-packages/prefect/cli/experimental.py", line 11, in <module>
    from prefect._experimental.plugins.manager import ENTRYPOINTS_GROUP
  File "/nix/store/3mvp9r4zzafz6ainyfa97jnmgy8rw5q7-prefect-3.4.24/lib/python3.13/site-packages/prefect/_experimental/plugins/__init__.py", line 16, in <module>
    from prefect._experimental.plugins.apply import apply_setup_result, summarize_env
  File "/nix/store/3mvp9r4zzafz6ainyfa97jnmgy8rw5q7-prefect-3.4.24/lib/python3.13/site-packages/prefect/_experimental/plugins/apply.py", line 10, in <module>
    from prefect._experimental.plugins.spec import SetupResult
  File "/nix/store/3mvp9r4zzafz6ainyfa97jnmgy8rw5q7-prefect-3.4.24/lib/python3.13/site-packages/prefect/_experimental/plugins/spec.py", line 14, in <module>
    import pluggy
ModuleNotFoundError: No module named 'pluggy'
```
