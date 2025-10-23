From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kfactory: 1.14.4 -> 2.0.0
Date: Thu, 23 Oct 2025 09:46:20 +0000
Message-ID: <454694.c3436025850@nixpkgs.nixlore.dev>
In-Reply-To: <454694@nixpkgs.nixlore.dev>
References: <454694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454694#issuecomment-3436025850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `kfactory` should be updated in sync with `gdsfactor`, as the latter has a dependency on the former with tight version requirements.

Done.
But most `kfactory` tests are failing with:
```
tests/conftest.py:42: in lazy_datadir
    assert kf.config.project_dir is not None
E   AssertionError: assert None is not None
E    +  where None = Settings(n_threads=64, logfilter=LogFilter(level=<LogLevel.INFO: 'INFO'>, regex=None), display_type='image', meta_form...debug_names=False, write_cell_properties=True, write_context_info=True, write_file_properties=True, show_function=None).project_dir
E    +    where Settings(n_threads=64, logfilter=LogFilter(level=<LogLevel.INFO: 'INFO'>, regex=None), display_type='image', meta_form...debug_names=False, write_cell_properties=True, write_context_info=True, write_file_properties=True, show_function=None) = kf.config
```
