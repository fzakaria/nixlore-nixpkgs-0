From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Fri, 05 Sep 2025 16:20:15 +0000
Message-ID: <439142.c3258937882@nixpkgs.nixlore.dev>
In-Reply-To: <439142@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#issuecomment-3258937882
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on aarch64-darwin
```
clickhouse> [11573/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/session_base.cpp.o
clickhouse> [11574/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/session.cpp.o
clickhouse> [11575/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/supported_response.cpp.o
clickhouse> [11576/12804] Generating StorageSystemLicenses.generated.cpp
clickhouse> FAILED: [code=1] src/Storages/System/StorageSystemLicenses.generated.cpp /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/build/src/Storages/System/StorageSystemLicenses.generated.cpp
clickhouse> cd /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/src/Storages/System && ./StorageSystemLicenses.sh /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source > /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/build/src/Storages/System/StorageSystemLicenses.generated.cpp
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 32: gfind: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 110: ggrep: command not found
clickhouse> /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/utils/list-licenses/list-licenses.sh: line 111: ggrep: command not found
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> cat: /nix/var/nix/builds/nix-build-clickhouse-25.8.2.29-lts.drv-13070-412394906/source/: Is a directory
clickhouse> [11577/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/statement.cpp.o
clickhouse> [11578/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/timestamp_generator.cpp.o
clickhouse> [11579/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/token_map_impl.cpp.o
clickhouse> [11580/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/token_aware_policy.cpp.o
clickhouse> [11581/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/testing.cpp.o
clickhouse> [11582/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/user_type_field_iterator.cpp.o
clickhouse> [11583/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/tuple.cpp.o
clickhouse> [11584/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/tracing_data_handler.cpp.o
clickhouse> [11585/12804] Building CXX object contrib/cassandra-cmake/CMakeFiles/_cassandra.dir/__/cassandra/src/token_map.cpp.o
clickhouse> ninja: build stopped: subcommand failed.
```
