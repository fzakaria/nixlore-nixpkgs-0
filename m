From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: caffe
Date: Sun, 13 Sep 2026 16:55:30 +0000
Message-ID: <562949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562949
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A caffe

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345079830

### Relevant log output
```console
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
unpacking source archive /nix/store/s6skhxnbcadba928qkm302q6hgifzbfb-source
source root is source
Running phase: patchPhase
applying patch /nix/store/hzrjl2rzy21kkxlkzx51wknql9x3w53i-cmake-minimum-required.patch
patching file CMakeLists.txt
applying patch /nix/store/cb3la5437bfsl1dbxxp05xgsrf5543bv-darwin.patch
patching file Makefile
patching file cmake/Dependencies.cmake
applying patch /nix/store/lga5apjn556q2v76na0vhdzppyy1ny2s-glog-cmake.patch
patching file cmake/Dependencies.cmake
patching file cmake/External/glog.cmake
patching file cmake/Modules/FindGlog.cmake
applying patch /nix/store/vivik2a0qjcywcxvh5g68f3j51lcp60c-random-shuffle.patch
patching file src/caffe/layers/hdf5_data_layer.cpp
applying patch /nix/store/b34b1xwdy3r09vnri7nmry2k2hjijvlz-random-shuffle-includes.patch
patching file src/caffe/layers/hdf5_data_layer.cpp
applying patch /nix/store/87jk3kdbn6wfjx5nzs162yif2lrmvhya-support-opencv4
patching file include/caffe/common.hpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0/share/doc/Caffe -DCMAKE_INSTALL_INFODIR=/nix/store/icw1hi2nx0az34lnfdrl9ky5p13zx8x3-caffe-1.0-bin/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/icw1hi2nx0az34lnfdrl9ky5p13zx8x3-caffe-1.0-bin/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/icw1hi2nx0az34lnfdrl9ky5p13zx8x3-caffe-1.0-bin/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/icw1hi2nx0az34lnfdrl9ky5p13zx8x3-caffe-1.0-bin/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0/lib -DCMAKE_STRIP=/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0 -DBUILD_python=OFF -DBLAS=open -DCPU_ONLY=ON -DUSE_LEVELDB=ON -DUSE_LMDB=ON -DPROTOC_EXE=/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/bin/protoc
-- The C compiler identification is GNU 15.3.0
-- The CXX compiler identification is GNU 15.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[33mCMake Warning (author) at cmake/Misc.cmake:32 (set):
  implicitly converting 'BOOLEAN' to 'STRING' type.
Call Stack (most recent call first):
  CMakeLists.txt:25 (include)
This warning is for project developers.  Use -Wno-author to suppress it.
[0m
[33mCMake Warning (policy) at cmake/Dependencies.cmake:8 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:46 (include)
This warning is for project developers.  Use -Wno-author or -Wno-policy to
suppress it.
[0m
-- Found Boost: /nix/store/wl9rk2c7m0jn8ikn0kmxbj0g2y1zhb6p-boost-1.91.0-dev/lib/cmake/Boost-1.91.0/BoostConfig.cmake (found suitable version "1.91.0", minimum required is "1.55") found components: thread filesystem
-- Found Threads: TRUE
-- Found GFlags: /nix/store/j617lll5igclscrvaxn192mxawh30dbc-gflags-2.3.0/include
-- Found gflags  (include: /nix/store/j617lll5igclscrvaxn192mxawh30dbc-gflags-2.3.0/include, library: /nix/store/j617lll5igclscrvaxn192mxawh30dbc-gflags-2.3.0/lib/libgflags.so)
-- Found Protobuf: /nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/lib/libprotobuf.so (found version "7.36.1")
-- Found PROTOBUF Compiler: /nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/bin/protoc
-- HDF5 C compiler wrapper is unable to compile a minimal HDF5 program.
-- HDF5 CXX compiler wrapper is unable to compile a minimal HDF5 program.
-- Found HDF5: /nix/store/00skrrvp7n0h3gp8najps2k51p15va33-hdf5-cpp-1.14.6/lib/libhdf5.so;/nix/store/00skrrvp7n0h3gp8najps2k51p15va33-hdf5-cpp-1.14.6/lib/libhdf5_cpp.so;/nix/store/00skrrvp7n0h3gp8najps2k51p15va33-hdf5-cpp-1.14.6/lib/libhdf5.so (found version "1.14.6") found components: HL
-- Found LMDB: /nix/store/pfk03c54997pnrjqmfjs7hc95chp9yb7-lmdb-0.9.36-dev/include
-- Found lmdb    (include: /nix/store/pfk03c54997pnrjqmfjs7hc95chp9yb7-lmdb-0.9.36-dev/include, library: /nix/store/gda6cm6kwx9p0pja5vxpdfnhmwbwg6n4-lmdb-0.9.36/lib/liblmdb.so)
-- Found LevelDB: /nix/store/adja5vj071qxrbqw4pzysbfncipl53xr-leveldb-1.23-dev/include
-- Found LevelDB (include: /nix/store/adja5vj071qxrbqw4pzysbfncipl53xr-leveldb-1.23-dev/include, library: /nix/store/87q10h1zr7irvrnmf2pm7nypk3rpn7db-leveldb-1.23/lib/libleveldb.so)
-- Found Snappy: /nix/store/83hvywmjpr07fi3ws6r560jp0vdc2c7p-snappy-1.2.2-dev/include
-- Found Snappy  (include: /nix/store/83hvywmjpr07fi3ws6r560jp0vdc2c7p-snappy-1.2.2-dev/include, library: /nix/store/bbbqxmgpaabk7fqp33k716xd8xmhixlf-snappy-1.2.2/lib/libsnappy.so)
-- -- CUDA is disabled. Building without it...
-- OpenCV found (/nix/store/hqwcir0yrhxa3b4zspz93ahvcky3d15v-opencv-4.13.0/lib/cmake/opencv4)
-- Found OpenBLAS libraries: /nix/store/2kjw70gcrvz5qz9a48nxssnczsv7a9kh-openblas-0.3.33/lib/libopenblas.so
-- Found OpenBLAS include: /nix/store/f4sbix1h6wz1hy75v1k7jgzf598rysi6-openblas-0.3.33-dev/include
-- Found Doxygen: /nix/store/1703sjhf782kzhh9vwxfvm1ldd1igmhx-doxygen-1.17.0/bin/doxygen (found version "1.17.0") found components: doxygen missing components: dot
-- Python interface is disabled or not all required dependencies found. Building without it...
-- Python interpeter is not found. Can't include *.ipynb files in docs. Skipping...
-- Detected Doxygen OUTPUT_DIRECTORY: ./doxygen/
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- 
-- ******************* Caffe Configuration Summary *******************
-- General:
--   Version           :   1.0.0
--   Git               :   unknown
--   System            :   Linux
--   C++ compiler      :   /nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/g++
--   Release CXX flags :   -O3 -DNDEBUG -fPIC -Wall -Wno-sign-compare -Wno-uninitialized
--   Debug CXX flags   :   -g -fPIC -Wall -Wno-sign-compare -Wno-uninitialized
--   Build type        :   Release
-- 
--   BUILD_SHARED_LIBS :   ON
--   BUILD_python      :   OFF
--   BUILD_matlab      :   OFF
--   BUILD_docs        :   ON
--   CPU_ONLY          :   ON
--   USE_OPENCV        :   ON
--   USE_LEVELDB       :   ON
--   USE_LMDB          :   ON
--   USE_NCCL          :   OFF
--   ALLOW_LMDB_NOLOCK :   OFF
-- 
-- Dependencies:
--   BLAS              :   Yes (open)
--   Boost             :   Yes (ver. 1.91)
--   glog              :   Yes
--   gflags            :   Yes
--   protobuf          :   Yes (ver. ..)
--   lmdb              :   Yes (ver. 0.9.36)
--   LevelDB           :   Yes (ver. 1.23)
--   Snappy            :   Yes (ver. 1.2.2)
--   OpenCV            :   Yes (ver. 4.13.0)
--   CUDA              :   No
-- 
-- Documentaion:
--   Doxygen           :   /nix/store/1703sjhf782kzhh9vwxfvm1ldd1igmhx-doxygen-1.17.0/bin/doxygen (1.17.0)
--   config_file       :   /build/source/.Doxyfile
-- 
-- Install:
--   Install path      :   /nix/store/fkb4m1cii7cb8rpxyq2rxkacasd7xdxc-caffe-1.0
-- 
-- Configuring done (2.8s)
-- Generating done (0.3s)
[33mCMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    PROTOC_EXE
    Protobuf_PROTOC_EXE

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash
[  0%] [1m[34mRunning C++/Python protocol buffer compiler on /build/source/src/caffe/proto/caffe.proto[0m
[  1%] [32mBuilding CXX object src/caffe/CMakeFiles/proto.dir/__/__/include/caffe/proto/caffe.pb.cc.o[0m
[  1%] [1m[32mLinking CXX static library ../../lib/libproto.a[0m
[  1%] Built target proto
[  1%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/blob.cpp.o[0m
[  1%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/common.cpp.o[0m
[  3%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/data_transformer.cpp.o[0m
[  3%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/internal_thread.cpp.o[0m
[  4%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layer.cpp.o[0m
[  4%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layer_factory.cpp.o[0m
[  6%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/absval_layer.cpp.o[0m
[  6%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/accuracy_layer.cpp.o[0m
[  7%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/argmax_layer.cpp.o[0m
[  7%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/base_conv_layer.cpp.o[0m
[  9%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/base_data_layer.cpp.o[0m
[  9%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/batch_norm_layer.cpp.o[0m
[ 10%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/batch_reindex_layer.cpp.o[0m
[ 10%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/bias_layer.cpp.o[0m
[ 12%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/bnll_layer.cpp.o[0m
[ 12%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/concat_layer.cpp.o[0m
[ 14%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/contrastive_loss_layer.cpp.o[0m
[ 14%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/conv_layer.cpp.o[0m
[ 15%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/crop_layer.cpp.o[0m
[ 15%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_conv_layer.cpp.o[0m
[ 17%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_lcn_layer.cpp.o[0m
[ 17%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_lrn_layer.cpp.o[0m
[ 17%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_pooling_layer.cpp.o[0m
[ 18%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_relu_layer.cpp.o[0m
[ 18%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_sigmoid_layer.cpp.o[0m
[ 20%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_softmax_layer.cpp.o[0m
[ 20%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/cudnn_tanh_layer.cpp.o[0m
[ 21%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/data_layer.cpp.o[0m
/build/source/src/caffe/layers/data_layer.cpp: In instantiation of '[01m[Kvoid caffe::DataLayer<Dtype>::[01;32m[KDataLayerSetUp[m[K(const std::vector<caffe::Blob<Dtype>*>&, const std::vector<caffe::Blob<Dtype>*>&) [35m[K[with Dtype = float][m[K[m[K':
[01m[K/build/source/src/caffe/layers/data_layer.cpp:133:1:[m[K   required from here
  133 | INSTANTIATE_CLASS(DataLayer);
[01m[K/build/source/src/caffe/layers/data_layer.cpp:34:24:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kbool google::protobuf::MessageLite::[01;32m[KParseFromString[m[K(std::string_view)[m[K', declared with attribute '[01m[Knodiscard[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
   34 |   [01;35m[Kdatum.ParseFromString(cursor_->value())[m[K;
      |   [01;35m[K~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/generated_message_tctable_decl.h:23[m[K,
                 from [01m[K/build/source/build/include/caffe/proto/caffe.pb.h:24[m[K,
                 from [01m[K/build/source/include/caffe/blob.hpp:9[m[K,
                 from [01m[K/build/source/include/caffe/data_transformer.hpp:6[m[K,
                 from [01m[K/build/source/src/caffe/layers/data_layer.cpp:8[m[K:
[01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/message_lite.h:534:3:[m[K [01;36m[Knote: [m[Kdeclared here
  534 |   [01;36m[KParseFromString[m[K(absl::string_view data);
      |   [01;36m[K^~~~~~~~~~~~~~~[m[K
/build/source/src/caffe/layers/data_layer.cpp: In instantiation of '[01m[Kvoid caffe::DataLayer<Dtype>::[01;32m[Kload_batch[m[K(caffe::Batch<Dtype>*) [35m[K[with Dtype = float][m[K[m[K':
[01m[K/build/source/src/caffe/layers/data_layer.cpp:133:1:[m[K   required from here
  133 | INSTANTIATE_CLASS(DataLayer);
[01m[K/build/source/src/caffe/layers/data_layer.cpp:98:26:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kbool google::protobuf::MessageLite::[01;32m[KParseFromString[m[K(std::string_view)[m[K', declared with attribute '[01m[Knodiscard[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
   98 |     [01;35m[Kdatum.ParseFromString(cursor_->value())[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/message_lite.h:534:3:[m[K [01;36m[Knote: [m[Kdeclared here
  534 |   [01;36m[KParseFromString[m[K(absl::string_view data);
      |   [01;36m[K^~~~~~~~~~~~~~~[m[K
/build/source/src/caffe/layers/data_layer.cpp: In instantiation of '[01m[Kvoid caffe::DataLayer<Dtype>::[01;32m[KDataLayerSetUp[m[K(const std::vector<caffe::Blob<Dtype>*>&, const std::vector<caffe::Blob<Dtype>*>&) [35m[K[with Dtype = double][m[K[m[K':
[01m[K/build/source/src/caffe/layers/data_layer.cpp:133:1:[m[K   required from here
  133 | INSTANTIATE_CLASS(DataLayer);
[01m[K/build/source/src/caffe/layers/data_layer.cpp:34:24:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kbool google::protobuf::MessageLite::[01;32m[KParseFromString[m[K(std::string_view)[m[K', declared with attribute '[01m[Knodiscard[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
   34 |   [01;35m[Kdatum.ParseFromString(cursor_->value())[m[K;
      |   [01;35m[K~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/message_lite.h:534:3:[m[K [01;36m[Knote: [m[Kdeclared here
  534 |   [01;36m[KParseFromString[m[K(absl::string_view data);
      |   [01;36m[K^~~~~~~~~~~~~~~[m[K
/build/source/src/caffe/layers/data_layer.cpp: In instantiation of '[01m[Kvoid caffe::DataLayer<Dtype>::[01;32m[Kload_batch[m[K(caffe::Batch<Dtype>*) [35m[K[with Dtype = double][m[K[m[K':
[01m[K/build/source/src/caffe/layers/data_layer.cpp:133:1:[m[K   required from here
  133 | INSTANTIATE_CLASS(DataLayer);
[01m[K/build/source/src/caffe/layers/data_layer.cpp:98:26:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kbool google::protobuf::MessageLite::[01;32m[KParseFromString[m[K(std::string_view)[m[K', declared with attribute '[01m[Knodiscard[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
   98 |     [01;35m[Kdatum.ParseFromString(cursor_->value())[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/message_lite.h:534:3:[m[K [01;36m[Knote: [m[Kdeclared here
  534 |   [01;36m[KParseFromString[m[K(absl::string_view data);
      |   [01;36m[K^~~~~~~~~~~~~~~[m[K
[ 21%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/deconv_layer.cpp.o[0m
[ 23%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/dropout_layer.cpp.o[0m
[ 23%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/dummy_data_layer.cpp.o[0m
[ 25%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/eltwise_layer.cpp.o[0m
[ 25%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/elu_layer.cpp.o[0m
[ 26%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/embed_layer.cpp.o[0m
[ 26%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/euclidean_loss_layer.cpp.o[0m
[ 28%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/exp_layer.cpp.o[0m
[ 28%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/filter_layer.cpp.o[0m
[ 29%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/flatten_layer.cpp.o[0m
[ 29%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/hdf5_data_layer.cpp.o[0m
[ 31%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/hdf5_output_layer.cpp.o[0m
[01m[K/build/source/src/caffe/layers/hdf5_data_layer.cpp:25:23:[m[K [01;35m[Kwarning: [m[Ktemplate-id not allowed for destructor in C++20 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-id-cdtor-Wtemplate-id-cdtor]8;;[m[K]
   25 | HDF5DataLayer<Dtype>::[01;35m[K~[m[KHDF5DataLayer<Dtype>() { }
      |                       [01;35m[K^[m[K
[01m[K/build/source/src/caffe/layers/hdf5_data_layer.cpp:25:23:[m[K [01;36m[Knote: [m[Kremove the '[01m[K< >[m[K'
[01m[K/build/source/src/caffe/layers/hdf5_output_layer.cpp:22:25:[m[K [01;35m[Kwarning: [m[Ktemplate-id not allowed for destructor in C++20 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-id-cdtor-Wtemplate-id-cdtor]8;;[m[K]
   22 | HDF5OutputLayer<Dtype>::[01;35m[K~[m[KHDF5OutputLayer<Dtype>() {
      |                         [01;35m[K^[m[K
[01m[K/build/source/src/caffe/layers/hdf5_output_layer.cpp:22:25:[m[K [01;36m[Knote: [m[Kremove the '[01m[K< >[m[K'
[ 31%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/hinge_loss_layer.cpp.o[0m
[ 32%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/im2col_layer.cpp.o[0m
[ 32%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/image_data_layer.cpp.o[0m
[ 32%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/infogain_loss_layer.cpp.o[0m
[01m[K/build/source/src/caffe/layers/image_data_layer.cpp:21:24:[m[K [01;35m[Kwarning: [m[Ktemplate-id not allowed for destructor in C++20 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-id-cdtor-Wtemplate-id-cdtor]8;;[m[K]
   21 | ImageDataLayer<Dtype>::[01;35m[K~[m[KImageDataLayer<Dtype>() {
      |                        [01;35m[K^[m[K
[01m[K/build/source/src/caffe/layers/image_data_layer.cpp:21:24:[m[K [01;36m[Knote: [m[Kremove the '[01m[K< >[m[K'
[ 34%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/inner_product_layer.cpp.o[0m
[ 34%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/input_layer.cpp.o[0m
[ 35%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/log_layer.cpp.o[0m
[ 35%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/loss_layer.cpp.o[0m
[ 37%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/lrn_layer.cpp.o[0m
[ 37%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/lstm_layer.cpp.o[0m
[ 39%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/lstm_unit_layer.cpp.o[0m
[ 39%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/memory_data_layer.cpp.o[0m
[ 40%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/multinomial_logistic_loss_layer.cpp.o[0m
[ 40%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/mvn_layer.cpp.o[0m
[ 42%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/neuron_layer.cpp.o[0m
[ 42%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/parameter_layer.cpp.o[0m
[ 43%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/pooling_layer.cpp.o[0m
[ 43%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/power_layer.cpp.o[0m
[ 45%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/prelu_layer.cpp.o[0m
[ 45%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/recurrent_layer.cpp.o[0m
[ 46%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/reduction_layer.cpp.o[0m
[ 46%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/relu_layer.cpp.o[0m
[ 48%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/reshape_layer.cpp.o[0m
[ 48%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/rnn_layer.cpp.o[0m
[ 48%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/scale_layer.cpp.o[0m
[ 50%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/sigmoid_cross_entropy_loss_layer.cpp.o[0m
[ 50%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/sigmoid_layer.cpp.o[0m
[ 51%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/silence_layer.cpp.o[0m
[ 51%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/slice_layer.cpp.o[0m
[ 53%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/softmax_layer.cpp.o[0m
[ 53%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/softmax_loss_layer.cpp.o[0m
[ 54%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/split_layer.cpp.o[0m
[ 54%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/spp_layer.cpp.o[0m
[ 56%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/tanh_layer.cpp.o[0m
[ 56%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/threshold_layer.cpp.o[0m
[ 57%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/tile_layer.cpp.o[0m
[ 57%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/layers/window_data_layer.cpp.o[0m
[ 59%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/net.cpp.o[0m
[01m[K/build/source/src/caffe/layers/window_data_layer.cpp:31:25:[m[K [01;35m[Kwarning: [m[Ktemplate-id not allowed for destructor in C++20 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-id-cdtor-Wtemplate-id-cdtor]8;;[m[K]
   31 | WindowDataLayer<Dtype>::[01;35m[K~[m[KWindowDataLayer<Dtype>() {
      |                         [01;35m[K^[m[K
[01m[K/build/source/src/caffe/layers/window_data_layer.cpp:31:25:[m[K [01;36m[Knote: [m[Kremove the '[01m[K< >[m[K'
[ 59%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/parallel.cpp.o[0m
[ 60%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/solver.cpp.o[0m
[ 60%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/solvers/adadelta_solver.cpp.o[0m
[ 62%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/solvers/adagrad_solver.cpp.o[0m
[ 62%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/solvers/adam_solver.cpp.o[0m
[ 64%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/solvers/nesterov_solver.cpp.o[0m
[ 64%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/solvers/rmsprop_solver.cpp.o[0m
[ 64%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/solvers/sgd_solver.cpp.o[0m
[ 65%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/syncedmem.cpp.o[0m
[ 65%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/benchmark.cpp.o[0m
[ 67%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/blocking_queue.cpp.o[0m
[ 67%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/cudnn.cpp.o[0m
[ 68%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/db.cpp.o[0m
[ 68%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/db_leveldb.cpp.o[0m
[ 70%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/db_lmdb.cpp.o[0m
[ 70%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/hdf5.cpp.o[0m
[ 71%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/im2col.cpp.o[0m
[ 71%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/insert_splits.cpp.o[0m
[ 73%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/io.cpp.o[0m
[ 73%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/math_functions.cpp.o[0m
[ 75%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/signal_handler.cpp.o[0m
[ 75%] [32mBuilding CXX object src/caffe/CMakeFiles/caffe.dir/util/upgrade_proto.cpp.o[0m
In file included from [01m[K/nix/store/wl9rk2c7m0jn8ikn0kmxbj0g2y1zhb6p-boost-1.91.0-dev/include/boost/bind.hpp:30[m[K,
                 from [01m[K/build/source/src/caffe/util/signal_handler.cpp:1[m[K:
[01m[K/nix/store/wl9rk2c7m0jn8ikn0kmxbj0g2y1zhb6p-boost-1.91.0-dev/include/boost/bind.hpp:36:1:[m[K [01;36m[Knote: [m[K'[01m[K#pragma message: The practice of declaring the Bind placeholders (_1, _2, ...) in the global namespace is deprecated. Please use <boost/bind/bind.hpp> + using namespace boost::placeholders, or define BOOST_BIND_GLOBAL_PLACEHOLDERS to retain the current behavior.[m[K'
   36 | [01;36m[KBOOST_PRAGMA_MESSAGE[m[K(
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[ 76%] [1m[32mLinking CXX shared library ../../lib/libcaffe.so[0m
[ 76%] Built target caffe
[ 76%] [32mBuilding CXX object tools/CMakeFiles/compute_image_mean.dir/compute_image_mean.cpp.o[0m
[ 76%] [32mBuilding CXX object tools/CMakeFiles/caffe.bin.dir/caffe.cpp.o[0m
[01m[K/build/source/tools/compute_image_mean.cpp:[m[K In function '[01m[Kint[01;32m[K main[m[K(int, char**)[m[K':
[01m[K/build/source/tools/compute_image_mean.cpp:54:24:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kbool google::protobuf::MessageLite::[01;32m[KParseFromString[m[K(std::string_view)[m[K', declared with attribute '[01m[Knodiscard[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
   54 |   [01;35m[Kdatum.ParseFromString(cursor->value())[m[K;
      |   [01;35m[K~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/generated_message_tctable_decl.h:23[m[K,
                 from [01m[K/build/source/build/include/caffe/proto/caffe.pb.h:24[m[K,
                 from [01m[K/build/source/tools/compute_image_mean.cpp:11[m[K:
[01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/message_lite.h:534:3:[m[K [01;36m[Knote: [m[Kdeclared here
  534 |   [01;36m[KParseFromString[m[K(absl::string_view data);
      |   [01;36m[K^~~~~~~~~~~~~~~[m[K
[01m[K/build/source/tools/compute_image_mean.cpp:73:26:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kbool google::protobuf::MessageLite::[01;32m[KParseFromString[m[K(std::string_view)[m[K', declared with attribute '[01m[Knodiscard[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
   73 |     [01;35m[Kdatum.ParseFromString(cursor->value())[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~[m[K
[01m[K/nix/store/4hdzvycn5mkg3xm1ggscp3mxz8005c3m-protobuf-36.1/include/google/protobuf/message_lite.h:534:3:[m[K [01;36m[Knote: [m[Kdeclared here
  534 |   [01;36m[KParseFromString[m[K(absl::string_view data);
      |   [01;36m[K^~~~~~~~~~~~~~~[m[K
[ 76%] [1m[32mLinking CXX executable compute_image_mean[0m
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/compute_image_mean.dir/compute_image_mean.cpp.o: undefined reference to symbol '_ZN4absl12lts_2026010712log_internal10LogMessage19CopyToEncodedBufferILNS2_10StringTypeE0EEEvSt17basic_string_viewIcSt11char_traitsIcEE'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/iqvb7h1ykhm12304qwx17xbncrhhy1g4-abseil-cpp-20260107.1/lib/libabsl_log_internal_message.so.2601.0.0: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [tools/CMakeFiles/compute_image_mean.dir/build.make:129: tools/compute_image_mean] Error 1
make[1]: *** [CMakeFiles/Makefile2:608: tools/CMakeFiles/compute_image_mean.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 78%] [1m[32mLinking CXX executable caffe[0m
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: CMakeFiles/caffe.bin.dir/caffe.cpp.o: undefined reference to symbol '_ZN4absl12lts_2026010712log_internal15LogMessageFatalD1Ev'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/iqvb7h1ykhm12304qwx17xbncrhhy1g4-abseil-cpp-20260107.1/lib/libabsl_log_internal_message.so.2601.0.0: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [tools/CMakeFiles/caffe.bin.dir/build.make:129: tools/caffe] Error 1
make[1]: *** [CMakeFiles/Makefile2:575: tools/CMakeFiles/caffe.bin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562949
