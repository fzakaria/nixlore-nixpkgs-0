From: "mm14141" <mm14141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: supercell-wx
Date: Tue, 18 Aug 2026 19:56:04 +0000
Message-ID: <554042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554042
X-GitHub-Login: mm14141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Attempt to build supercell-wx in nixos-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342454025

### Relevant log output

```console
[522/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/digital_precipitation_data_array_packet.cpp.o
[523/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/digital_radial_data_array_packet.cpp.o
[524/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/digital_raster_data_array_packet.cpp.o
[525/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/general_status_message.cpp.o
[526/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/generic_radial_data_packet.cpp.o
[527/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/generic_data_packet.cpp.o
[528/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/graphic_alphanumeric_block.cpp.o
[529/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/graphic_product_message.cpp.o
[530/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/hda_hail_symbol_packet.cpp.o
[531/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/level3_message.cpp.o
[532/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/level3_message_factory.cpp.o
[533/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/level3_message_header.cpp.o
[534/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/linked_contour_vector_packet.cpp.o
[535/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/linked_vector_packet.cpp.o
[536/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/packet.cpp.o
[537/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/mesocyclone_symbol_packet.cpp.o
[538/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/packet_factory.cpp.o
[539/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/point_feature_symbol_packet.cpp.o
[540/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/point_graphic_symbol_packet.cpp.o
[541/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/precipitation_rate_data_array_packet.cpp.o
[542/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/product_symbology_block.cpp.o
[543/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/product_description_block.cpp.o
[544/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/radar_coded_message.cpp.o
[545/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/radial_data_packet.cpp.o
[546/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/raster_data_packet.cpp.o
[547/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/scit_data_packet.cpp.o
[548/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/set_color_level_packet.cpp.o
[549/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/special_graphic_symbol_packet.cpp.o
[550/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/sti_circle_symbol_packet.cpp.o
[551/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/storm_id_symbol_packet.cpp.o
[552/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/tabular_alphanumeric_block.cpp.o
[553/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/storm_tracking_information_message.cpp.o
[554/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/tabular_product_message.cpp.o
[555/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/text_and_special_symbol_packet.cpp.o
[556/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/unlinked_contour_vector_packet.cpp.o
[557/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/unlinked_vector_packet.cpp.o
[558/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/vector_arrow_data_packet.cpp.o
[559/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/wind_barb_data_packet.cpp.o
[560/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_reader.cpp.o
[561/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o
FAILED: [code=1] wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o 
/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/g++ -DFMT_SHARED -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DSPDLOG_SHARED_LIB -I/build/source/external/hsluv-c/src -I/build/source/wxdata/include -I/build/source/wxdata/source -I/build/source/external/units/include -isystem /nix/store/0h5bizxank017bq7674x0z7qhgs54dzq-libxml2-2.15.3-dev/include/libxml2 -Wno-error=deprecated-declarations -Wno-error=free-nonheap-object -Wno-error=maybe-uninitialized -Wno-error=restrict -Wno-error=stringop-overflow -DQT_NO_USE_NODISCARD_FILE_OPEN -DBOOST_ALL_NO_LIB -O3 -DNDEBUG -std=c++20 -Wall -Wextra -Wpedantic -Werror -Wno-maybe-uninitialized -g -MD -MT wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o -MF wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o.d -o wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o -c /build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp
/build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp: In member function 'bool scwx::zip::ZipStreamWriter::Impl::AddFile(const std::string&, const T&, zip_flags_t)':
/build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp:370:9: error: 'memcpy' is not a member of 'std'; did you mean 'wmemcpy'? [-Wtemplate-body]
  370 |    std::memcpy(buffer, content.data(), content.size());
      |         ^~~~~~
      |         wmemcpy
[562/823] Automatic MOC and UIC for target scwx-qt
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.11 (Zokor), 26.11.20260807.f13ff45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cc7ff4ysismx0c3778v8gc6b14plrz3z-source`

### Notify maintainers

@aware70 
@dpaulat 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554042
