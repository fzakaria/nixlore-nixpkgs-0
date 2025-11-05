From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Wed, 05 Nov 2025 20:13:25 +0000
Message-ID: <458799.c3493152822@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3493152822
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 nixosConfigurations.Nix.config.nixpkgs.hostPlatform
```nix
nix-repl> nixosConfigurations.Nix.config.nixpkgs.hostPlatform
{
  aesSupport = false;
  androidNdkVersion = null;
  androidSdkVersion = null;
  avx2Support = false;
  avx512Support = false;
  avxSupport = false;
  canExecute = «lambda canExecute @ /nix/store/s2qjclak8mvkrjmz3v426365j0ymn3jp-source/lib/systems/default.nix:96:11»;
  config = "x86_64-unknown-linux-gnu";
  darwinArch = "x86_64";
  darwinMinVersion = "11.3";
  darwinMinVersionVariable = null;
  darwinPlatform = null;
  darwinSdkVersion = "11.3";
  efiArch = "x64";
  emulator = «lambda emulator @ /nix/store/s2qjclak8mvkrjmz3v426365j0ymn3jp-source/lib/systems/default.nix:408:13»;
  emulatorAvailable = «lambda emulatorAvailable @ /nix/store/s2qjclak8mvkrjmz3v426365j0ymn3jp-source/lib/systems/default.nix:401:31»;
  extensions = { ... };
  fma4Support = false;
  fmaSupport = false;
  gcc = { };
  go = { ... };
  hasSharedLibraries = true;
  is32bit = false;
  is64bit = true;
  isAarch = false;
  isAarch32 = false;
  isAarch64 = false;
  isAbiElfv1 = false;
  isAbiElfv2 = false;
  isAlpha = false;
  isAndroid = false;
  isArmv7 = false;
  isAvr = false;
  isBSD = false;
  isBigEndian = false;
  isCompatible = «lambda isCompatible @ /nix/store/s2qjclak8mvkrjmz3v426365j0ymn3jp-source/lib/systems/default.nix:115:11»;
  isCygwin = false;
  isDarwin = false;
  isEfi = true;
  isElf = true;
  isFreeBSD = false;
  isGenode = false;
  isGhcjs = false;
  isGnu = true;
  isILP32 = false;
  isJavaScript = false;
  isLinux = true;
  isLittleEndian = true;
  isLoongArch64 = false;
  isM68k = false;
  isMacOS = false;
  isMacho = false;
  isMicroBlaze = false;
  isMinGW = false;
  isMips = false;
  isMips32 = false;
  isMips64 = false;
  isMips64n32 = false;
  isMips64n64 = false;
  isMmix = false;
  isMsp430 = false;
  isMsvc = false;
  isMusl = false;
  isNetBSD = false;
  isNone = false;
  isOpenBSD = false;
  isOr1k = false;
  isPower = false;
  isPower64 = false;
  isRedox = false;
  isRiscV = false;
  isRiscV32 = false;
  isRiscV64 = false;
  isRx = false;
  isS390 = false;
  isS390x = false;
  isSparc = false;
  isSparc64 = false;
  isStatic = false;
  isSunOS = false;
  isUClibc = false;
  isUnix = true;
  isVc4 = false;
  isWasi = false;
  isWasm = false;
  isWindows = false;
  isi686 = false;
  isiOS = false;
  isx86 = true;
  isx86_32 = false;
  isx86_64 = true;
  lasxSupport = false;
  libDir = "lib64";
  libc = "glibc";
  linker = "bfd";
  linux-kernel = { ... };
  linuxArch = "x86_64";
  lsxSupport = false;
  node = { ... };
  parsed = { ... };
  qemuArch = "x86_64";
  rust = { ... };
  rustc = { };
  sse3Support = false;
  sse4_1Support = false;
  sse4_2Support = false;
  sse4_aSupport = false;
  ssse3Support = false;
  staticEmulatorAvailable = «lambda staticEmulatorAvailable @ /nix/store/s2qjclak8mvkrjmz3v426365j0ymn3jp-source/lib/systems/default.nix:405:13»;
  system = "x86_64-linux";
  ubootArch = "x86_64";
  uname = { ... };
  useAndroidPrebuilt = false;
  useLLVM = false;
  useiOSPrebuilt = false;
}
```
My previous nixpkgs commit 01b6809f7f9d1183a2b3e081f0a1e6f8f415cb09

nix-repl> :p builtins.readFile nixosConfigurations.Nix.pkgs.cudaPackages.cuda_cudart.drvPath
```nix
Derive([("dev","/nix/store/9lvfc9rfvy7wnj4xxi43qnfpx7wlp6hh-cuda_cudart-12.8.90-dev","",""),("lib","/nix/store/1280lc3ka9npz191wk54ghbnx7s9j1wc-cuda_cudart-12.8.90-lib","",""),("out","/nix/store/m9sr6x17snn3rwgx6drmfivp6syji1qm-cuda_cudart-12.8.90","",""),("static","/nix/store/nl27rhxzdyg3qirbxszxlnganmj0k7lc-cuda_cudart-12.8.90-static","",""),("stubs","/nix/store/nvcx0zpgk3xpibfr6dvj0s8ww5lscbm9-cuda_cudart-12.8.90-stubs","","")],[("/nix/store/57dc50g7ri6iyk287l2lq70gi9x7802y-stdenv-linux.drv",["out"]),("/nix/store/6kln5jc2vrflzhqjik73bq8d1bi351hj-bash-5.3p3.drv",["out"]),("/nix/store/csn2adchl5yyh8kiy4mcaf3bb490zh7n-gcc-14.3.0.drv",["lib"]),("/nix/store/f1nraayivkhvxhw3k1rgkz3d10w8c7zm-mark-for-cudatoolkit-root-hook.drv",["out"]),("/nix/store/fm2mnspvfj4b4igf1nfdgmiaw58rypmw-auto-patchelf-hook.drv",["out"]),("/nix/store/wqcwm43sfifawvp6jx8zs31di0y8wxnc-cuda_cudart-linux-x86_64-12.8.90-archive.tar.xz.drv",["out"]),("/nix/store/z4bgpmhcnzjnfqfpyrfzlcggyrlrv65a-auto-add-driver-runpath-hook.drv",["out"])],["/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],"x86_64-linux","/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash",["-e","/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],[("__json","{\"allowFHSReferences\":false,\"appendRunpaths\":[\"$ORIGIN\"],\"autoPatchelfIgnoreMissingDeps\":[\"libcuda.so\",\"libcuda.so.*\"],\"badPlatformsConditions\":{\"No source\":false},\"brokenConditions\":{\"Duplicate entries in outputs\":false,\"lib output follows static output\":false},\"buildInputs\":[\"/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib\"],\"builder\":\"/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash\",\"cmakeFlags\":[],\"configureFlags\":[],\"depsBuildBuild\":[],\"depsBuildBuildPropagated\":[],\"depsBuildTarget\":[],\"depsBuildTargetPropagated\":[],\"depsHostHost\":[],\"depsHostHostPropagated\":[],\"depsTargetTarget\":[],\"depsTargetTargetPropagated\":[],\"doCheck\":false,\"doInstallCheck\":true,\"dontBuild\":true,\"env\":{\"majorMinorVersion\":\"12.8\"},\"installPhase\":\"runHook preInstall\\nmkdir -p \\\"$out\\\"\\nmv * \\\"$out\\\"\\nmoveToOutput \\\"lib\\\" \\\"$lib\\\"\\nmoveToOutput \\\"lib64\\\" \\\"$lib\\\"\\nmoveToOutput \\\"**/*.a\\\" \\\"$static\\\"\\nmoveToOutput \\\"share/pkgconfig\\\" \\\"$dev\\\"\\nmoveToOutput \\\"**/*.pc\\\" \\\"$dev\\\"\\nmoveToOutput \\\"**/*.cmake\\\" \\\"$dev\\\"\\n\\nrunHook postInstall\\n\",\"majorMinorVersion\":\"12.8\",\"mesonFlags\":[],\"name\":\"cuda_cudart-12.8.90\",\"nativeBuildInputs\":[\"/nix/store/fp0h0aq7qcjfqsy258ha9fdb3h8alkg4-auto-patchelf-hook\",\"/nix/store/58yxkq9cxy0r5zbbv0g6hzk31filvrj1-auto-add-driver-runpath-hook\",\"/nix/store/dnvhidlj828ccs5v9srgmblr1qq8nd7y-mark-for-cudatoolkit-root-hook\"],\"outputChecks\":{\"dev\":{},\"lib\":{},\"out\":{},\"static\":{},\"stubs\":{}},\"outputToPatterns\":{\"bin\":[\"bin\"],\"dev\":[\"share/pkgconfig\",\"**/*.pc\",\"**/*.cmake\"],\"lib\":[\"lib\",\"lib64\"],\"python\":[\"**/*.whl\"],\"sample\":[\"samples\"],\"static\":[\"**/*.a\"]},\"outputs\":[\"out\",\"lib\",\"static\",\"dev\",\"stubs\"],\"patches\":[],\"pname\":\"cuda_cudart\",\"postFixup\":\"mv \\\"${!outputDev}/share\\\" \\\"${!outputDev}/lib\\\"\\nmoveToOutput lib/stubs \\\"$stubs\\\"\\nln -s \\\"$stubs\\\"/lib/stubs/* \\\"$stubs\\\"/lib/\\nln -s \\\"$stubs\\\"/lib/stubs \\\"${!outputLib}/lib/stubs\\\"\\n\",\"postInstallCheck\":\"echo \\\"Executing postInstallCheck\\\"\\n\\nif [[ -z \\\"${allowFHSReferences-}\\\" ]]; then\\n  mapfile -t outputPaths < <(for o in $(getAllOutputNames); do echo \\\"${!o}\\\"; done)\\n  if grep --max-count=5 --recursive --exclude=LICENSE /usr/ \\\"${outputPaths[@]}\\\"; then\\n    echo \\\"Detected references to /usr\\\" >&2\\n    exit 1\\n  fi\\nfi\\n\",\"postPatch\":\"for path in pkg-config pkgconfig; do\\n  [[ -d \\\"$path\\\" ]] || continue\\n  mkdir -p share/pkgconfig\\n  mv \\\"$path\\\"/* share/pkgconfig/\\n  rmdir \\\"$path\\\"\\ndone\\nfor pc in share/pkgconfig/*.pc; do\\n  sed -i \\\\\\n    -e \\\"s|^cudaroot\\\\s*=.*\\\\$|cudaroot=${!outputDev}|\\\" \\\\\\n    -e \\\"s|^libdir\\\\s*=.*/lib\\\\$|libdir=${!outputLib}/lib|\\\" \\\\\\n    -e \\\"s|^includedir\\\\s*=.*/include\\\\$|includedir=${!outputDev}/include|\\\" \\\\\\n    \\\"$pc\\\"\\ndone\\nfor pc in share/pkgconfig/*-\\\"$majorMinorVersion.pc\\\"; do\\n  ln -s \\\"$(basename \\\"$pc\\\")\\\" \\\"${pc%-$majorMinorVersion.pc}\\\".pc\\ndone\\nwhile IFS= read -r -d $'\\\\0' path; do\\n  sed -i \\\\\\n    -e \\\"s|^libdir\\\\s*=.*/lib\\\\$|libdir=${!outputLib}/lib/stubs|\\\" \\\\\\n    -e \\\"s|^Libs\\\\s*:\\\\(.*\\\\)\\\\$|Libs: \\\\1 -Wl,-rpath,/run/opengl-driver/lib|\\\" \\\\\\n    \\\"$path\\\"\\ndone < <(find -iname 'cuda-*.pc' -print0)\\nif [[ -f lib/stubs/libcuda.so && ! -f lib/stubs/libcuda.so.1 ]]; then\\n  ln -s libcuda.so lib/stubs/libcuda.so.1\\nfi\\n\",\"postPatchelf\":\"true\\n\",\"postPhases\":[\"postPatchelf\"],\"preFixup\":\"export propagatedBuildOutputs=\\\"${propagatedBuildOutputs[@]}\\\"\\n\",\"propagatedBuildInputs\":[],\"propagatedBuildOutputs\":[\"out\",\"lib\",\"static\",\"stubs\"],\"propagatedNativeBuildInputs\":[],\"src\":\"/nix/store/qblpjr7adjbfsklpgcbcy3nfnd6v9zzf-cuda_cudart-linux-x86_64-12.8.90-archive.tar.xz\",\"stdenv\":\"/nix/store/5289l08kwfvlpvv946zagr3jw5q6bf4y-stdenv-linux\",\"strictDeps\":true,\"system\":\"x86_64-linux\",\"version\":\"12.8.90\"}"),("dev","/nix/store/9lvfc9rfvy7wnj4xxi43qnfpx7wlp6hh-cuda_cudart-12.8.90-dev"),("lib","/nix/store/1280lc3ka9npz191wk54ghbnx7s9j1wc-cuda_cudart-12.8.90-lib"),("out","/nix/store/m9sr6x17snn3rwgx6drmfivp6syji1qm-cuda_cudart-12.8.90"),("static","/nix/store/nl27rhxzdyg3qirbxszxlnganmj0k7lc-cuda_cudart-12.8.90-static"),("stubs","/nix/store/nvcx0zpgk3xpibfr6dvj0s8ww5lscbm9-cuda_cudart-12.8.90-stubs")])
```
Current commit:

nix-repl> :p builtins.readFile nixosConfigurations.Nix.pkgs.cudaPackages.cuda_cudart.drvPath
```nix
Derive([("out","/nix/store/8ghj4121a34kj9wlk7l650qidpdf4drw-cuda12.8-cuda_cudart-12.8.90","","")],[("/nix/store/2g97wg03fpfn0ws4khbpsn13ba1kg3im-cuda_cudart-12.8.90-source.drv",["out"]),("/nix/store/6kln5jc2vrflzhqjik73bq8d1bi351hj-bash-5.3p3.drv",["out"]),("/nix/store/8ppw14a504chxsas935a7lda8bj61ra0-stdenv-linux.drv",["out"]),("/nix/store/ch0iixvhmwcnjfn4x30x2z086dx809vk-auto-add-cuda-compat-runpath-hook.drv",["out"]),("/nix/store/csn2adchl5yyh8kiy4mcaf3bb490zh7n-gcc-14.3.0.drv",["lib"]),("/nix/store/j47yqdf7fm8y9x3j6ydg7xjz9hf61ryk-auto-patchelf-hook.drv",["out"]),("/nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv",["out"]),("/nix/store/vrh1naccl3kc07flbzzgndvrhw6kbhh2-cuda12.8-cuda_cccl-12.8.90.drv",["out"]),("/nix/store/xqikspfipck04bx7645gsyg46665nnn3-mark-for-cudatoolkit-root-hook.drv",["out"]),("/nix/store/z4bgpmhcnzjnfqfpyrfzlcggyrlrv65a-auto-add-driver-runpath-hook.drv",["out"])],["/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/rd3j6arqyx228zk1ds4gn5c48q1g536h-buildRedistHook.bash","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],"x86_64-linux","/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash",["-e","/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],[("__json","{\"allowFHSReferences\":false,\"appendRunpaths\":[\"$ORIGIN\"],\"buildInputs\":[\"/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib\"],\"builder\":\"/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash\",\"cmakeFlags\":[],\"configureFlags\":[],\"cudaMajorMinorVersion\":\"12.8\",\"cudaMajorVersion\":\"12\",\"depsBuildBuild\":[],\"depsBuildBuildPropagated\":[],\"depsBuildTarget\":[],\"depsBuildTargetPropagated\":[],\"depsHostHost\":[],\"depsHostHostPropagated\":[],\"depsTargetTarget\":[],\"depsTargetTargetPropagated\":[],\"doCheck\":false,\"doInstallCheck\":true,\"dontBuild\":true,\"env\":{},\"installPhase\":\"runHook preInstall\\nmkdir -p \\\"$out\\\"\\nnixLog \\\"moving tree to output out\\\"\\nmv * \\\"$out\\\"\\n\\nrunHook postInstall\\n\",\"mesonFlags\":[],\"name\":\"cuda12.8-cuda_cudart-12.8.90\",\"nativeBuildInputs\":[\"/nix/store/rd3j6arqyx228zk1ds4gn5c48q1g536h-buildRedistHook.bash\",\"/nix/store/fp0h0aq7qcjfqsy258ha9fdb3h8alkg4-auto-patchelf-hook\",\"/nix/store/58yxkq9cxy0r5zbbv0g6hzk31filvrj1-auto-add-driver-runpath-hook\",\"/nix/store/cf1igmhra5p798azjwv4dxnga3w13k02-mark-for-cudatoolkit-root-hook\",\"/nix/store/4zya584dfp321hgi5d0yp82ab232wadn-auto-add-cuda-compat-runpath-hook\"],\"outputBin\":\"out\",\"outputChecks\":{\"out\":{\"disallowedRequisites\":[\"/nix/store/nx3zrq28qgajxyg50rk1xa0vph8ns71f-cuda12.8-cuda_nvcc-12.8.93\"]}},\"outputDev\":\"out\",\"outputDoc\":\"out\",\"outputInclude\":\"out\",\"outputLib\":\"out\",\"outputOut\":\"out\",\"outputPython\":\"out\",\"outputSamples\":\"out\",\"outputStatic\":\"out\",\"outputStubs\":\"out\",\"outputs\":[\"out\"],\"patches\":[],\"pname\":\"cuda_cudart\",\"postInstall\":\"pushd \\\"${!outputStubs:?}/lib/stubs\\\" >/dev/null\\nif [[ -f libcuda.so && ! -f libcuda.so.1 ]]; then\\n  nixLog \\\"creating versioned symlink for libcuda.so stub\\\"\\n  ln -srv libcuda.so libcuda.so.1\\nfi\\npopd >/dev/null\\n\",\"postPatch\":\"local path=\\\"\\\"\\nwhile IFS= read -r -d $'\\\\0' path; do\\n  nixLog \\\"patching $path\\\"\\n  sed -i \\\\\\n    -e \\\"s|^cudaroot\\\\s*=.*\\\\$||\\\" \\\\\\n    -e \\\"s|^Libs\\\\s*:\\\\(.*\\\\)\\\\$|Libs: \\\\1 -Wl,-rpath,/run/opengl-driver/lib|\\\" \\\\\\n    \\\"$path\\\"\\ndone < <(find -iname 'cudart-*.pc' -print0)\\nunset -v path\\nlocal path=\\\"\\\"\\nwhile IFS= read -r -d $'\\\\0' path; do\\n  nixLog \\\"patching $path\\\"\\n  sed -i \\\\\\n    -e \\\"s|^cudaroot\\\\s*=.*\\\\$||\\\" \\\\\\n    -e \\\"s|^libdir\\\\s*=.*/lib\\\\$|libdir=${!outputStubs:?}/lib/stubs|\\\" \\\\\\n    -e \\\"s|^Libs\\\\s*:\\\\(.*\\\\)\\\\$|Libs: \\\\1 -Wl,-rpath,/run/opengl-driver/lib|\\\" \\\\\\n    \\\"$path\\\"\\ndone < <(find -iname 'cuda-*.pc' -print0)\\nunset -v path\\n\",\"propagatedBuildInputs\":[\"/nix/store/03372430dmi7rx8dv4i9wym0mh20mx3s-cuda12.8-cuda_cccl-12.8.90\",\"/nix/store/6lnv84qhzjsdyiqli7wdw5a6v5fl108d-cuda12.8-cuda_compat-12.8.39468522\"],\"propagatedBuildOutputs\":[],\"propagatedNativeBuildInputs\":[],\"src\":\"/nix/store/7zv9wvyr77dzbxjs2swpna1zjwpjrj3d-cuda_cudart-12.8.90-source\",\"stdenv\":\"/nix/store/jsj1sql9id9c10sxmg7rvq3pj0f1l19b-stdenv-linux\",\"strictDeps\":true,\"system\":\"x86_64-linux\",\"version\":\"12.8.90\"}"),("out","/nix/store/8ghj4121a34kj9wlk7l650qidpdf4drw-cuda12.8-cuda_cudart-12.8.90")])

```
My nvidia flake:
```nix
{
  config,
  pkgs,
  lib,
  self,
  ...
}: let
  inherit (lib) mkIf mkDefault mkMerge versionOlder;

  dev = config.modules.device;
  env = config.modules.usrEnv;
in {
...
    # nvidia drivers are unfree software
    nixpkgs.config = {
      allowUnfree = true;
      cudaSupport = true;
      nvidia.acceptLicense = true;
      cudaForwardCompat = false;
      cudaCapabilities = ["8.6"];
    };
```
The difference between old commit cuda_cudartt and new commit is `propagatedBuildInputs`.
Previously, there was none in  `propagatedBuildInputs`., now `cuda_compat` and `cuda12.8-cuda_cccl-12.8.90` in  `propagatedBuildInputs`, also `cuda-compat-runpath` in current drv.

It's look like issue in my config, but I geniuly have no clue what/where to look.. Of course, I can just set `false` in my nixpkgs fork..
If  package in `propagatedBuildInputs` , this packaged verified by `hostPlatform` already right?
