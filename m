From: "laczek14" <laczek14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] koboldcpp: 1.110 -> 1.119
Date: Mon, 24 Aug 2026 07:54:09 +0000
Message-ID: <555519.c5392263446@nixpkgs.nixlore.dev>
In-Reply-To: <555519@nixpkgs.nixlore.dev>
References: <555519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555519#issuecomment-5392263446
X-GitHub-Login: laczek14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know why does this error happen after i built the koboldcpp packagge from release26.05?
```
File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 12955, in <module>
    main(launch_args=parser.parse_args(),default_args=parser.parse_args([]))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 11486, in main
    kcpp_main_process(args,global_memory,using_gui_launcher)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 12134, in kcpp_main_process
    init_library() # Note: if blas does not exist and is enabled, program will crash.
    ~~~~~~~~~~~~^^
  File "/nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/.koboldcpp.unwrapped-wrapped", line 979, in init_library
    handle = ctypes.CDLL(os.path.join(dir_path, libname))
  File "/nix/store/xqnbm0vgqcq9b1b54c80qj9s0qhbwa08-python3-3.13.15/lib/python3.13/ctypes/__init__.py", line 361, in __init__
    self._handle = self._load_library(name, mode, handle, winmode)
                   ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xqnbm0vgqcq9b1b54c80qj9s0qhbwa08-python3-3.13.15/lib/python3.13/ctypes/__init__.py", line 403, in _load_library
    return _dlopen(name, mode)
OSError: /nix/store/62hlpn50p00r30jzz9n6wbwfk52i5k5b-koboldcpp-1.119/bin/koboldcpp_cublas.so: undefined symbol: cuMemRelease
```
