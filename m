From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.19.0 -> 0.26.0
Date: Fri, 19 Sep 2025 05:45:18 +0000
Message-ID: <444229.c3310681891@nixpkgs.nixlore.dev>
In-Reply-To: <444229@nixpkgs.nixlore.dev>
References: <444229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444229#issuecomment-3310681891
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run `nixpkgs-review` on my computer but it returns 403 HTTP code.
```
$ GITHUB_TOKEN=xxxx , nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/444229
-> Fetching eval results from GitHub actions
Traceback (most recent call last):
File "/nix/store/y6fnhlzflry74nyi706qfvpbmgp23iiy-nixpkgs-review-3.4.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
sys.exit(main())
^^^^^^
File "/nix/store/y6fnhlzflry74nyi706qfvpbmgp23iiy-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/__init__.py", line 11, in main
cli.main(command, args)
File "/nix/store/y6fnhlzflry74nyi706qfvpbmgp23iiy-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/cli/__init__.py", line 354, in main
return cast(str, args.func(args))
^^^^^^^^^^^^^^^
File "/nix/store/y6fnhlzflry74nyi706qfvpbmgp23iiy-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/cli/pr.py", line 120, in pr_command
(pr, builddir.path, review.build_pr(pr), review.head_commit)
^^^^^^^^^^^^^^^^^^^
File "/nix/store/y6fnhlzflry74nyi706qfvpbmgp23iiy-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/review.py", line 327, in build_pr
packages_per_system = self.github_client.get_github_action_eval_result(pr)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/y6fnhlzflry74nyi706qfvpbmgp23iiy-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 194, in get_github_action_eval_result
changed_paths: Any = self.get_json_from_artifact(
^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/y6fnhlzflry74nyi706qfvpbmgp23iiy-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 129, in get_json_from_artifact
with no_redirect_opener.open(req) as resp:
^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/urllib/request.py", line 521, in open
response = meth(req, response)
^^^^^^^^^^^^^^^^^^^
File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/urllib/request.py", line 630, in http_response
response = self.parent.error(
^^^^^^^^^^^^^^^^^^
File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/urllib/request.py", line 559, in error
return self._call_chain(*args)
^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/urllib/request.py", line 492, in _call_chain
result = func(*args)
^^^^^^^^^^^
File "/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/urllib/request.py", line 639, in http_error_default
raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 403: Forbidden
```
