From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rclone-ui_2.8.1_=E2=86=92_3.1.3?=
Date: Wed, 24 Dec 2025 22:21:13 +0000
Message-ID: <473895.c3690562650@nixpkgs.nixlore.dev>
In-Reply-To: <473895@nixpkgs.nixlore.dev>
References: <473895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473895#issuecomment-3690562650
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I cannot do much at the moment, I have an error from `fetchCargoVendor`.
@TomaSajt sorry to bother you, is there a way to resolve this issue?
```nix
Traceback (most recent call last):
  File "/nix/store/9gciyzl1fd27ilz6l5yixk1lx0jhla4s-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
    main()
    ~~~~^^
  File "/nix/store/9gciyzl1fd27ilz6l5yixk1lx0jhla4s-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
    subcommand_func()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/9gciyzl1fd27ilz6l5yixk1lx0jhla4s-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 337, in <lambda>
    "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
                             ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9gciyzl1fd27ilz6l5yixk1lx0jhla4s-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 294, in create_vendor
    copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9gciyzl1fd27ilz6l5yixk1lx0jhla4s-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 233, in copy_and_patch_git_crate_subtree
    shutil.copytree(crate_tree, crate_out_dir, ignore=ignore_func)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dfmwyrsadrd7qrf8d5fy2p469ljrvjj8-python3-3.13.9-env/lib/python3.13/shutil.py", line 593, in copytree
    return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
                     ignore=ignore, copy_function=copy_function,
                     ignore_dangling_symlinks=ignore_dangling_symlinks,
                     dirs_exist_ok=dirs_exist_ok)
  File "/nix/store/dfmwyrsadrd7qrf8d5fy2p469ljrvjj8-python3-3.13.9-env/lib/python3.13/shutil.py", line 491, in _copytree
    os.makedirs(dst, exist_ok=dirs_exist_ok)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen os>", line 228, in makedirs
FileExistsError: [Errno 17] File exists: '/nix/store/h19c52hh367dbf3s2b23mbrniyzbgiqf-rclone-ui-3.1.3-vendor/tao-macros-0.1.3'
```
