From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mktxp: 1.2.14 -> 1.2.16
Date: Sun, 09 Nov 2025 12:11:21 +0000
Message-ID: <459703.c3508122959@nixpkgs.nixlore.dev>
In-Reply-To: <459703@nixpkgs.nixlore.dev>
References: <459703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459703#issuecomment-3508122959
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the build is broken.
```
$ /nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/bin/mktxp
Traceback (most recent call last):
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/bin/.mktxp-wrapped", line 6, in <module>
    from mktxp.cli.dispatch import main
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/cli/dispatch.py", line 19, in <module>
    from mktxp.flow.processor.base_proc import ExportProcessor, OutputProcessor
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/flow/processor/base_proc.py", line 21, in <module>
    from mktxp.flow.collector_registry import CollectorRegistry
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/flow/collector_registry.py", line 19, in <module>
    from mktxp.collector.connection_collector import IPConnectionCollector
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/collector/connection_collector.py", line 16, in <module>
    from mktxp.flow.processor.output import BaseOutputProcessor
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/flow/processor/output.py", line 21, in <module>
    from mktxp.datasource.wireless_ds import WirelessMetricsDataSource
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/datasource/wireless_ds.py", line 16, in <module>
    from mktxp.flow.router_entry import RouterEntryWirelessType
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/flow/router_entry.py", line 18, in <module>
    from mktxp.flow.router_connection import RouterAPIConnection
  File "/nix/store/n3wanxlr2mnvwvbfhzrdxh3a07s99vzw-mktxp-1.2.15/lib/python3.13/site-packages/mktxp/flow/router_connection.py", line 21, in <module>
    import yaml
ModuleNotFoundError: No module named 'yaml'
```
