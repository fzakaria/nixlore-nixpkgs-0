From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-dlfw-inspect: init at 0.2
Date: Thu, 13 Aug 2026 16:04:04 +0000
Message-ID: <541747.c5283063138@nixpkgs.nixlore.dev>
In-Reply-To: <541747@nixpkgs.nixlore.dev>
References: <541747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541747#issuecomment-5283063138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something broke the build in the meantime:
```
  python3.14-nvidia-dlfw-inspect> StopIteration
  python3.14-nvidia-dlfw-inspect> 
  python3.14-nvidia-dlfw-inspect> During handling of the above exception, another exception occurred:
  python3.14-nvidia-dlfw-inspect> 
  python3.14-nvidia-dlfw-inspect> Traceback (most recent call last):
  python3.13-nvidia-dlfw-inspect> creating build/bdist.linux-x86_64/wheel/nvdlfw_inspect/debug_features
  python3.13-nvidia-dlfw-inspect> copying build/lib/nvdlfw_inspect/debug_features/__init__.py -> build/bdist.linux-x86_64/wheel/./nvdlfw_inspect/debug_features
  python3.13-nvidia-dlfw-inspect> copying build/lib/nvdlfw_inspect/debug_features/generic_feature_api.py -> build/bdist.linux-x86_64/wheel/./nvdlfw_inspect/debug_features
  python3.14-nvidia-dlfw-inspect>   File "<string>", line 1, in <module>
  python3.14-nvidia-dlfw-inspect>     from importlib.metadata import version; import sys; print(version(sys.argv[1]))
  python3.14-nvidia-dlfw-inspect>                                                               ~~~~~~~^^^^^^^^^^^^^
  python3.14-nvidia-dlfw-inspect>   File "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py", line 987, in version
  python3.14-nvidia-dlfw-inspect>     return distribution(distribution_name).version
  python3.14-nvidia-dlfw-inspect>            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  python3.14-nvidia-dlfw-inspect>   File "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py", line 960, in distribution
  python3.14-nvidia-dlfw-inspect>     return Distribution.from_name(distribution_name)
  python3.14-nvidia-dlfw-inspect>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  python3.13-nvidia-dlfw-inspect> copying build/lib/nvdlfw_inspect/debug_features/log_tensor_stats.py -> build/bdist.linux-x86_64/wheel/./nvdlfw_inspect/debug_features
  python3.13-nvidia-dlfw-inspect> running install_egg_info
  python3.14-nvidia-dlfw-inspect>   File "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/__init__.py", line 409, in from_name
  python3.14-nvidia-dlfw-inspect>     raise PackageNotFoundError(name)
  python3.14-nvidia-dlfw-inspect> importlib.metadata.PackageNotFoundError: No package metadata was found for nvidia-dlfw-inspect
  python3.13-nvidia-dlfw-inspect> running egg_info
  python3.13-nvidia-dlfw-inspect> writing nvdlfw_inspect.egg-info/PKG-INFO
  python3.13-nvidia-dlfw-inspect> writing dependency_links to nvdlfw_inspect.egg-info/dependency_links.txt
  python3.13-nvidia-dlfw-inspect> writing requirements to nvdlfw_inspect.egg-info/requires.txt
  python3.13-nvidia-dlfw-inspect> writing top-level names to nvdlfw_inspect.egg-info/top_level.txt

```
