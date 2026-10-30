From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelfmark: 1.4.0 -> 1.5.1
Date: Fri, 30 Oct 2026 18:46:54 +0000
Message-ID: <579860.c6530870979@nixpkgs.nixlore.dev>
In-Reply-To: <579860@nixpkgs.nixlore.dev>
References: <579860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579860#issuecomment-6530870979
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
subtest: Health endpoint responds
machine: must succeed: curl --fail http://localhost:8084/api/health
machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
machine #                                  Dload  Upload  Total   Spent   Left   Speed
machine #   0      0   0      0   0      0      0      0                              0[   32.025552] shelfmark[850]: [2026-10-30 16:09:24 +0000] [850] [ERROR] Control server error'
machine #   0      0   0      0   0      0      0      0           00:01              0  0      0   0      0   0      0      0      0           00:02              0  0      0   0  s
machine # [   37.706558] shelfmark[863]: Traceback (most recent call last):
machine # [   37.711525] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/arbiter.py", line 713,r
machine # [   37.721142] shelfmark[863]:     worker.init_process()
machine # [   37.725817] shelfmark[863]:     ~~~~~~~~~~~~~~~~~~~^^
machine # [   37.730376] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/workers/ggevent.py", ls
machine # [   37.741412] shelfmark[863]:     super().init_process()
machine # [   37.744138] shelfmark[863]:     ~~~~~~~~~~~~~~~~~~~~^^
machine # [   37.748113] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/workers/base.py", lines
machine # [   37.757494] shelfmark[863]:     self.load_wsgi()
machine # [   37.762646] shelfmark[863]:     ~~~~~~~~~~~~~~^^
machine # [   37.763984] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/workers/base.py", linei
machine # [   37.773375] shelfmark[863]:     self.wsgi = self.app.wsgi()
machine # [   37.777739] shelfmark[863]:                 ~~~~~~~~~~~~~^^
machine # [   37.780993] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/app/base.py", line 66,i
machine # [   37.791369] shelfmark[863]:     self.callable = self.load()
machine # [   37.796187] shelfmark[863]:                     ~~~~~~~~~^^
machine # [   37.799828] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/app/wsgiapp.py", line d
machine # [   37.807398] shelfmark[863]:     return self.load_wsgiapp()
machine # [   37.811917] shelfmark[863]:            ~~~~~~~~~~~~~~~~~^^
machine # [   37.813897] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/app/wsgiapp.py", line p
machine # [   37.821334] shelfmark[863]:     return util.import_app(self.app_uri)
machine # [   37.826227] shelfmark[863]:            ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
machine # [   37.828922] shelfmark[863]:   File "/nix/store/9h4yznianiv61x4a6s6s2xs9bdvp3m90-python3.14-gunicorn-26.0.0/lib/python3.14/site-packages/gunicorn/util.py", line 411, inp
machine # [   37.836901] shelfmark[863]:     mod = importlib.import_module(module)
machine # [   37.839924] shelfmark[863]:   File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py", line 88, in import_module
machine # [   37.847330] shelfmark[863]:     return _bootstrap._gcd_import(name[level:], package, level)
machine # [   37.852738] shelfmark[863]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # [   37.856512] shelfmark[863]:   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
machine # [   37.861063] shelfmark[863]:   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
machine # [   37.864901] shelfmark[863]:   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
machine # [   37.869331] shelfmark[863]:   File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
machine # [   37.875339] shelfmark[863]:   File "<frozen importlib._bootstrap_external>", line 763, in exec_module
machine # [   37.877835] shelfmark[863]:   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
machine # [   37.884336] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/main.py", line 74, in <module>
machine # [   37.891813] shelfmark[863]:     from shelfmark.core.release_inspect_routes import register_release_inspect_routes
machine # [   37.895957] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/core/release_inspect_routes.py", line 16, in <module>
machine # [   37.902759] shelfmark[863]:     from shelfmark.release_sources import get_handler
machine # [   37.906149] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/release_sources/__init__.py", line 648, in <module>
machine # [   37.915583] shelfmark[863]:     _ensure_builtin_sources_registered()
machine # [   37.918434] shelfmark[863]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
machine # [   37.921785] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/release_sources/__init__.py", line 524, in _ensure_bud
machine # [   37.928363] shelfmark[863]:     import_module(module_name)
machine # [   37.932892] shelfmark[863]:     ~~~~~~~~~~~~~^^^^^^^^^^^^^
machine # [   37.934334] shelfmark[863]:   File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py", line 88, in import_module
machine # [   37.941302] shelfmark[863]:     return _bootstrap._gcd_import(name[level:], package, level)
machine # [   37.944668] shelfmark[863]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # [   37.951910] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/release_sources/audiobookbay/__init__.py", line 4, in>
machine # [   37.959570] shelfmark[863]:     from shelfmark.release_sources.audiobookbay import handler as handler
machine # [   37.962869] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/release_sources/audiobookbay/handler.py", line 10, in>
machine # [   37.970767] shelfmark[863]:     from shelfmark.download.clients import (
machine # [   37.973197] shelfmark[863]:     ...<3 lines>...
machine # [   37.976824] shelfmark[863]:     )
machine # [   37.978329] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/download/clients/__init__.py", line 500, in <module>
machine # [   37.986130] shelfmark[863]:     _ensure_builtin_clients_registered()
machine # [   37.989174] shelfmark[863]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
machine # [   37.993714] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/download/clients/__init__.py", line 405, in _ensure_bd
machine # [   38.000448] shelfmark[863]:     import_module(module_name)
machine # [   38.003181] shelfmark[863]:     ~~~~~~~~~~~~~^^^^^^^^^^^^^
machine # [   38.008794] shelfmark[863]:   File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py", line 88, in import_module
machine # [   38.014915] shelfmark[863]:     return _bootstrap._gcd_import(name[level:], package, level)
machine # [   38.019935] shelfmark[863]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # [   38.022259] shelfmark[863]:   File "/nix/store/v988l8dhgz43ililfy8jykqcpy7qw7am-shelfmark-1.5.1/libexec/shelfmark/download/clients/sabnzbd.py", line 11, in <module>
machine # [   38.036467] shelfmark[863]:     from publicsuffixlist import PublicSuffixList
machine # [   38.041236] shelfmark[863]: ModuleNotFoundError: No module named 'publicsuffixlist'
machine # [   38.048045] shelfmark[863]: No module named 'publicsuffixlist'
machine # [   38.058260] shelfmark[863]: [2026-10-30 16:09:29 +0000] [863] [INFO] Worker exiting (pid: 863)
machine #   0      0   0      0   0      0      0      0           00:06              0[   38.834124] shelfmark[850]: [2026-10-30 16:09:31 +0000] [850] [ERROR] Worker (pid:863) exi.
machine # [   38.843368] shelfmark[850]: [2026-10-30 16:09:31 +0000] [850] [ERROR] Shutting down: Master
machine # [   38.847960] shelfmark[850]: [2026-10-30 16:09:31 +0000] [850] [ERROR] Reason: Worker failed to boot.
```
