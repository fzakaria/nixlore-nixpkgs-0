From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_signal-desktop_8.4.1_=E2=86=92_8.5.0?=
Date: Tue, 07 Apr 2026 14:02:20 +0000
Message-ID: <507619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507619
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

signal-desktop

### Upstream version

8.5.0

### Nixpkgs version

8.4.1

### Changelog

https://github.com/signalapp/Signal-Desktop/releases/tag/v8.5.0

### Additional context

Seems like the automated update failed: https://r.ryantm.com/log/signal-desktop/2026-04-06.log

Locally I'm getting
```
+ gclient2nix generate https://github.com/signalapp/webrtc@7444h
evaluating {"args": {"owner": "signalapp", "repo": "webrtc", "tag": "7444h"}, "deps": {}, "fetcher": "fetchFromGitHub"}
DEPS:1426: SyntaxWarning: invalid escape sequence '\.'
evaluating {"args": {"rev": "3e6e75d1961a90054ee0e3030ee66b6a04164c10", "url": "https://chromium.googlesource.com/chromium/src/buildtools"}, "deps": {}, "fetcher": "fetchFromGitiles"}
Traceback (most recent call last):
  File "/nix/store/hz4nn3fq064i45a6v2jjkp8k79wv3w47-gclient2nix/bin/.gclient2nix-wrapped", line 234, in <module>
    cli()
    ~~~^^
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/site-packages/click/core.py", line 1442, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/site-packages/click/core.py", line 1363, in main
    rv = self.invoke(ctx)
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/site-packages/click/core.py", line 1830, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/site-packages/click/core.py", line 1226, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/site-packages/click/core.py", line 794, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/hz4nn3fq064i45a6v2jjkp8k79wv3w47-gclient2nix/bin/.gclient2nix-wrapped", line 222, in generate
    repo.eval()
    ~~~~~~~~~^^
  File "/nix/store/hz4nn3fq064i45a6v2jjkp8k79wv3w47-gclient2nix/bin/.gclient2nix-wrapped", line 86, in eval
    self.get_deps(
    ~~~~~~~~~~~~~^
        {
        ^
    ...<9 lines>...
        "",
        ^^^
    )
    ^
  File "/nix/store/hz4nn3fq064i45a6v2jjkp8k79wv3w47-gclient2nix/bin/.gclient2nix-wrapped", line 83, in get_deps
    self.deps[dep_path].get_deps(repo_vars, dep_path)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hz4nn3fq064i45a6v2jjkp8k79wv3w47-gclient2nix/bin/.gclient2nix-wrapped", line 62, in get_deps
    deps_file = self.get_file("DEPS")
  File "/nix/store/hz4nn3fq064i45a6v2jjkp8k79wv3w47-gclient2nix/bin/.gclient2nix-wrapped", line 178, in get_file
    urlopen(
    ~~~~~~~^
        f"{self.args['url']}/+/{rev_or_tag}/{filepath}?format=TEXT"
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ).read()
    ^
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/urllib/request.py", line 189, in urlopen
    return opener.open(url, data, timeout)
           ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/urllib/request.py", line 495, in open
    response = meth(req, response)
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/urllib/request.py", line 604, in http_response
    response = self.parent.error(
        'http', request, response, code, msg, hdrs)
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/urllib/request.py", line 533, in error
    return self._call_chain(*args)
           ~~~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/urllib/request.py", line 466, in _call_chain
    result = func(*args)
  File "/nix/store/kccpdvppb63pkqv043pg1srm0r7ydrid-python3-3.13.12-env/lib/python3.13/urllib/request.py", line 613, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 403: Forbidden


--- SHOWING ERROR LOG FOR signal-desktop-8.4.1 ----------------------
```
seems google is blocking the requests?

### Notify maintainers

@eclairevoyant @iamanaws @marcin-serwin @teutat3s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507619
