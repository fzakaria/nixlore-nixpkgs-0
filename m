From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.105.3 -> 1.106.3
Date: Wed, 20 Aug 2025 08:32:02 +0000
Message-ID: <434087.c3204826413@nixpkgs.nixlore.dev>
In-Reply-To: <434087@nixpkgs.nixlore.dev>
References: <434087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434087#issuecomment-3204826413
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I'm not able to merge somehow:
```
[nix-shell:~/.cache/nixpkgs-review/pr-434087]$ nixpkgs-review merge
Merging https://github.com/NixOS/nixpkgs/pull/434087
Traceback (most recent call last):
  File "/nix/store/m95aw938qgfpf8fzkd8k1gcphwgjvaix-nixpkgs-review-3.4.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/m95aw938qgfpf8fzkd8k1gcphwgjvaix-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/__init__.py", line 11, in main
    cli.main(command, args)
  File "/nix/store/m95aw938qgfpf8fzkd8k1gcphwgjvaix-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/cli/__init__.py", line 354, in main
    return cast(str, args.func(args))
                     ^^^^^^^^^^^^^^^
  File "/nix/store/m95aw938qgfpf8fzkd8k1gcphwgjvaix-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/cli/merge.py", line 10, in merge_command
    github_client.merge_pr(get_current_pr())
  File "/nix/store/m95aw938qgfpf8fzkd8k1gcphwgjvaix-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 105, in merge_pr
    return self.put(f"/repos/NixOS/nixpkgs/pulls/{pr}/merge")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m95aw938qgfpf8fzkd8k1gcphwgjvaix-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 74, in put
    return self._request(path, "PUT")
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m95aw938qgfpf8fzkd8k1gcphwgjvaix-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/github.py", line 64, in _request
    with urllib.request.urlopen(req) as resp:  # noqa: S310
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/urllib/request.py", line 215, in urlopen
    return opener.open(url, data, timeout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/urllib/request.py", line 521, in open
    response = meth(req, response)
               ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/urllib/request.py", line 630, in http_response
    response = self.parent.error(
               ^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/urllib/request.py", line 559, in error
    return self._call_chain(*args)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/urllib/request.py", line 492, in _call_chain
    result = func(*args)
             ^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/urllib/request.py", line 639, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 404: Not Found
```
