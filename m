From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Tue, 27 Oct 2026 07:40:01 +0000
Message-ID: <576276.c6436405386@nixpkgs.nixlore.dev>
In-Reply-To: <576276@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#issuecomment-6436405386
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Adding pride CSS class flag-black-history
Exception in thread preview-converter:
Traceback (most recent call last):
  File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/threading.py", line 1082, in _bootstrap_inner
    self._context.run(self.run)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/threading.py", line 1024, in run
    self._target(*self._args, **self._kwargs)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/lp6asv4x41a85k809qak9bbv7a6vq2hq-apostrophe-3.5/lib/python3.14/site-packages/apostrophe/preview_converter.py", line 59, in __do_convert
    text = helpers.pandoc_convert(text, fr=fr, to="html5", args=args)
  File "/nix/store/lp6asv4x41a85k809qak9bbv7a6vq2hq-apostrophe-3.5/lib/python3.14/site-packages/apostrophe/helpers.py", line 135, in pandoc_convert
    return pypandoc.convert_text(
           ~~~~~~~~~~~~~~~~~~~~~^
        text, to, fr, extra_args=args, outputfile=outputfile)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4lssqs20vljw8sa4287fhk2i8293r0d0-python3.14-pypandoc-1.16.2/lib/python3.14/site-packages/pypandoc/__init__.py", line 118, in convert_text
    return _convert_input(
        source,
    ...<8 lines>...
        cworkdir=cworkdir,
    )
  File "/nix/store/4lssqs20vljw8sa4287fhk2i8293r0d0-python3.14-pypandoc-1.16.2/lib/python3.14/site-packages/pypandoc/__init__.py", line 528, in _convert_input
    raise RuntimeError(
        f'Pandoc died with exitcode "{p.returncode}" during conversion: {stderr}'
    )
RuntimeError: Pandoc died with exitcode "6" during conversion: Unknown option --math-method.
Try pandoc --help for more information.
```
