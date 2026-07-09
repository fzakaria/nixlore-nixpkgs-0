From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moz-idb-edit: init at unstable-2025-10-13
Date: Thu, 09 Jul 2026 09:28:25 +0000
Message-ID: <501762.c4923607413@nixpkgs.nixlore.dev>
In-Reply-To: <501762@nixpkgs.nixlore.dev>
References: <501762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501762#issuecomment-4923607413
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the latest Firefox versions are not supported yet. I get this error when using `list-extensions`:
```
Traceback (most recent call last):
  File "/nix/store/f8j43slzc9209m1d9qw801vcvyf6kn3b-moz-idb-edit-0-unstable-2025-10-13/bin/.moz-idb-edit-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/f8j43slzc9209m1d9qw801vcvyf6kn3b-moz-idb-edit-0-unstable-2025-10-13/lib/python3.14/site-packages/mozidbedit/__init__.py", line 605, in main
    return args.handler(parser, args)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/f8j43slzc9209m1d9qw801vcvyf6kn3b-moz-idb-edit-0-unstable-2025-10-13/lib/python3.14/site-packages/mozidbedit/__init__.py", line 393, in handle_list_extensions
    ext_infos = sorted(find_ext_info(profile_path))
  File "/nix/store/f8j43slzc9209m1d9qw801vcvyf6kn3b-moz-idb-edit-0-unstable-2025-10-13/lib/python3.14/site-packages/mozidbedit/__init__.py", line 111, in find_ext_info
    assert ext_data.get("schemaVersion") == 36
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
```
