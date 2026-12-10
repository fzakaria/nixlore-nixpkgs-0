From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmongocrypt: 1.7.4 -> 1.20.4
Date: Thu, 10 Dec 2026 13:20:48 +0000
Message-ID: <559872.c7587387059@nixpkgs.nixlore.dev>
In-Reply-To: <559872@nixpkgs.nixlore.dev>
References: <559872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559872#issuecomment-7587387059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 libmongocrypt> -- The C compiler identification is GNU 16.2.0
  libmongocrypt> -- Detecting C compiler ABI info
  libmongocrypt> -- Detecting C compiler ABI info - done
  libmongocrypt> -- Check for working C compiler: /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/gcc - skipped
  libmongocrypt> -- Detecting C compile features
  libmongocrypt> -- Detecting C compile features - done
  libmongocrypt> -- The CXX compiler identification is GNU 16.2.0
  libmongocrypt> -- Detecting CXX compiler ABI info
  libmongocrypt> -- Detecting CXX compiler ABI info - done
  libmongocrypt> -- Check for working CXX compiler: /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/g++ - skipped
  libmongocrypt> -- Detecting CXX compile features
  libmongocrypt> -- Detecting CXX compile features - done
  libmongocrypt> -- NOTE: Using system-wide libbson library. This is intended only for package maintainers.
  libmongocrypt> CMake Error at cmake/ImportBSON.cmake:78 (find_package):
  libmongocrypt>   Could not find a configuration file for package "bson" that is compatible
  libmongocrypt>   with requested version "2.0".
  libmongocrypt> 
  libmongocrypt>   The following configuration files were considered but not accepted:
  libmongocrypt> 
  libmongocrypt>     /nix/store/9ic3r3bsmzks1av1mhd6jhj8kb7b0pdn-mongoc-1.30.9/lib/cmake/bson-1.30.9/bsonConfig.cmake, version: 1.30.9
  libmongocrypt>       The version found is not compatible with the version requested.
  libmongocrypt> 
  libmongocrypt> Call Stack (most recent call first):
  libmongocrypt>   cmake/ImportBSON.cmake:151 (_import_bson)
  libmongocrypt>   CMakeLists.txt:29 (include)
  libmongocrypt> 
  libmongocrypt> 
  libmongocrypt> -- Configuring incomplete, errors occurred!
```
