From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: 26.05 -> 26.11.1
Date: Sat, 07 Nov 2026 15:05:12 +0000
Message-ID: <583758.c6708680343@nixpkgs.nixlore.dev>
In-Reply-To: <583758@nixpkgs.nixlore.dev>
References: <583758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583758#issuecomment-6708680343
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583758`
Commit: `c738064f019751e9041b96cd9cbb3414514874d0`

---
### `x86_64-linux`

  ❌ 9 packages failed to build:

- blender
- blender-oneapi
- blendfarm
- exhibit
- f3d
- openusd
- python313Packages.f3d
- python313Packages.openusd
- python314Packages.f3d

  ✅ 2 packages built:

- python314Packages.openusd
- vtk_9_6

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- f3d
- openusd
- python313Packages.f3d
- python314Packages.f3d
- vtk_9_6

  ✅ 3 packages built:

- blender
- python313Packages.openusd
- python314Packages.openusd

---

openusd
<pre>/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
  235 |     HdRetainedTypedSampledDataSource&lt;bool&gt;(const bool&amp; value)
      |                                           ^
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: note: remove the ‘&lt; &gt;’
[3515/5152] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flattenedXformDataSourceProvider.cpp.o
In file included from /build/source/pxr/imaging/hd/flattenedDataSourceProvider.h:13,
                 from /build/source/pxr/imaging/hd/flattenedXformDataSourceProvider.h:12,
                 from /build/source/pxr/imaging/hd/flattenedXformDataSourceProvider.cpp:7:
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
  235 |     HdRetainedTypedSampledDataSource&lt;bool&gt;(const bool&amp; value)
      |                                           ^
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: note: remove the ‘&lt; &gt;’
[3516/5152] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/flatteningSceneIndex.cpp.o
In file included from /build/source/pxr/imaging/hd/flattenedDataSourceProvider.h:13,
                 from /build/source/pxr/imaging/hd/flatteningSceneIndex.cpp:8:
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
  235 |     HdRetainedTypedSampledDataSource&lt;bool&gt;(const bool&amp; value)
      |                                           ^
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: note: remove the ‘&lt; &gt;’
ninja: build stopped: subcommand failed.</pre>

python313Packages.openusd
<pre>/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: note: remove the ‘&lt; &gt;’
[4198/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/distantLightAdapter.cpp.o
[4199/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/capsuleAdapter.cpp.o
[4200/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/fieldAdapter.cpp.o
[4201/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/cylinderAdapter.cpp.o
[4202/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/domeLight_1Adapter.cpp.o
In file included from /build/source/pxr/usdImaging/usdImaging/domeLight_1Adapter.cpp:15:
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
  235 |     HdRetainedTypedSampledDataSource&lt;bool&gt;(const bool&amp; value)
      |                                           ^
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: note: remove the ‘&lt; &gt;’
[4203/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/dataSourceAttribute.cpp.o
[4204/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/delegate.cpp.o
[4205/5061] Building CXX object pxr/usdImaging/usdImaging/CMakeFiles/usdImaging.dir/legacyRenderSettingsSceneIndex.cpp.o
In file included from /build/source/pxr/usdImaging/usdImaging/legacyRenderSettingsSceneIndex.cpp:14:
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
  235 |     HdRetainedTypedSampledDataSource&lt;bool&gt;(const bool&amp; value)
      |                                           ^
/build/source/pxr/imaging/hd/retainedDataSource.h:235:43: note: remove the ‘&lt; &gt;’
ninja: build stopped: subcommand failed.</pre>
