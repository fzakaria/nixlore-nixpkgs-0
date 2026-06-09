From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Tue, 09 Jun 2026 21:33:32 +0000
Message-ID: <524404.c4664269013@nixpkgs.nixlore.dev>
In-Reply-To: <524404@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#issuecomment-4664269013
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This somehow broke my Grafana provisioning setup:
```
tructuredAttrs is enabled
Traceback (most recent call last):
  File "/nix/store/rwprw0xp9ss8r2mzd630w5kkdlqzzhyf-remarshal-0.17.1/bin/.json2yaml-wrapped", line 9, in <modul>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/rwprw0xp9ss8r2mzd630w5kkdlqzzhyf-remarshal-0.17.1/lib/python3.13/site-packages/remarshal.py">
    run(sys.argv)
    ~~~^^^^^^^^^^
  File "/nix/store/rwprw0xp9ss8r2mzd630w5kkdlqzzhyf-remarshal-0.17.1/lib/python3.13/site-packages/remarshal.py">
    remarshal(
    ~~~~~~~~~^
        args.input,
        ^^^^^^^^^^^
    ...<9 lines>...
        yaml_options=args.yaml_options,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/rwprw0xp9ss8r2mzd630w5kkdlqzzhyf-remarshal-0.17.1/lib/python3.13/site-packages/remarshal.py">
    parsed = parsed[unwrap]
             ~~~~~~^^^^^^^^
KeyError: 'value'
```
