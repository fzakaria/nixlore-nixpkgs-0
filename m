From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtb: fix updateScript with version-regex
Date: Tue, 20 Oct 2026 08:58:19 +0000
Message-ID: <576226.c6287324627@nixpkgs.nixlore.dev>
In-Reply-To: <576226@nixpkgs.nixlore.dev>
References: <576226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576226#issuecomment-6287324627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576226`
Commit: `a8b73c4317369fc4e7eadef9f876270f5f436fb9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- xtb

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- xtb

---

xtb
<pre>
  277 |    subroutine writeInfo(self, unit, num)
      |                                     1~~
Warning: Unused dummy argument &#x27;num&#x27; at (1) [-Wunused-dummy-argument]
[68/403] Compiling Fortran object libxtb.so.6.7.1.p/src_ptb_vdzp.F90.o
../src/ptb/vdzp.F90:120:27:

  120 |    real(wp), parameter :: val_el(max_elem) = [ &amp;
      |                           1~~~~~~~~~~~~~~~
Warning: Unused PRIVATE module variable &#x27;val_el&#x27; declared at (1) [-Wunused-value]
[69/403] Compiling Fortran object libxtb.so.6.7.1.p/src_ptb_integrals.F90.o
FAILED: [code=1] libxtb.so.6.7.1.p/src_ptb_integrals.F90.o libxtb.so.6.7.1.p/xtb_ptb_integrals.mod
gfortran -Ilibxtb.so.6.7.1.p -I. -I.. -I../include -I/nix/store/ghl60fqmigddmv7v6m9a6skfwfny0cwz-lapack-3-dev/include -I/nix/store/vpsp7ndw5jy1gc026nsmva33wjlk0hsr-blas-3-dev/include -I/nix/store/66hz354m7s57mjmp8pm5g4jgqi3rlzf8-mctc-lib-0.5.1-dev/include -I/nix/store/66hz354m7s57mjmp8pm5g4jgqi3rlzf8-mctc-lib-0.5.1-dev/include/mctc-lib/modules -I/nix/store/s4m2h007j5jpy5364xdsgndxfpp3hpda-tblite-0.6.0-dev/include -I/nix/store/s4m2h007j5jpy5364xdsgndxfpp3hpda-tblite-0.6.0-dev/include/tblite/gcc-16.2.0 -I/nix/store/2lwsx9dpiwh6kqzb8xqgyc958wmbfzmj-multicharge-0.5.0-dev/include -I/nix/store/2lwsx9dpiwh6kqzb8xqgyc958wmbfzmj-multicharge-0.5.0-dev/include/multicharge/gcc-16.2.0 -I/nix/store/2rgdqia2jm6sffaszp40072idaplbxdz-dftd4-4.2.0-dev/include -I/nix/store/2rgdqia2jm6sffaszp40072idaplbxdz-dftd4-4.2.0-dev/include/dftd4 -I/nix/store/v1lwpqpsmb2nrp6yj5h2ljxyyn96xlh5-cpcm-x-1.1.0-dev/include -I/nix/store/v1lwpqpsmb2nrp6yj5h2ljxyyn96xlh5-cpcm-x-1.1.0-dev/include/cpx/gcc-16.2.0 -I/nix/store/ayrmg85kkf17b01cfhcxllbfqxz03xki-toml-f-0.5.1-dev/include -I/nix/store/ayrmg85kkf17b01cfhcxllbfqxz03xki-toml-f-0.5.1-dev/include/toml-f/modules -I/nix/store/azlyffzzxigx9wdizbwnm9wdfhkb0qvc-numsa-0.2.0-dev/include -I/nix/store/azlyffzzxigx9wdizbwnm9wdfhkb0qvc-numsa-0.2.0-dev/include/numsa/gcc-16.2.0 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -fdefault-real-8 -fdefault-double-8 -ffree-line-length-none -fbacktrace -fPIC -fopenmp -pthread -fopenmp -DWITH_TBLITE=1 -DWITH_CPCMX=1 -Jlibxtb.so.6.7.1.p -o libxtb.so.6.7.1.p/src_ptb_integrals.F90.o -c ../src/ptb/integrals.F90
../src/ptb/integrals.F90:28:8:

   28 |    use tblite_integral_native_integrals, only: get_dipole_integrals, overlap_cgto, &amp;
      |        1
Fatal Error: Cannot open module file &#x27;tblite_integral_native_integrals.mod&#x27; for reading at (1): No such file or directory
compilation terminated.
ninja: build stopped: subcommand failed.</pre>

---

xtb
<pre>
  277 |    subroutine writeInfo(self, unit, num)
      |                                     1~~
Warning: Unused dummy argument &#x27;num&#x27; at (1) [-Wunused-dummy-argument]
[68/403] Compiling Fortran object libxtb.so.6.7.1.p/src_ptb_vdzp.F90.o
../src/ptb/vdzp.F90:120:27:

  120 |    real(wp), parameter :: val_el(max_elem) = [ &amp;
      |                           1~~~~~~~~~~~~~~~
Warning: Unused PRIVATE module variable &#x27;val_el&#x27; declared at (1) [-Wunused-value]
[69/403] Compiling Fortran object libxtb.so.6.7.1.p/src_ptb_integrals.F90.o
FAILED: [code=1] libxtb.so.6.7.1.p/src_ptb_integrals.F90.o libxtb.so.6.7.1.p/xtb_ptb_integrals.mod
gfortran -Ilibxtb.so.6.7.1.p -I. -I.. -I../include -I/nix/store/q11i9w8vwjm86h8ag3f3z5bg8hg92q4j-lapack-3-dev/include -I/nix/store/n7icfw68824fjyh7lr6h63mq4nyddy7j-blas-3-dev/include -I/nix/store/zwr7ch9kqiv5b0r7sdyfpmkjnzld838q-mctc-lib-0.5.1-dev/include -I/nix/store/zwr7ch9kqiv5b0r7sdyfpmkjnzld838q-mctc-lib-0.5.1-dev/include/mctc-lib/modules -I/nix/store/by65js1cvqm0svliqvvxhkqqsi8b6p84-tblite-0.6.0-dev/include -I/nix/store/by65js1cvqm0svliqvvxhkqqsi8b6p84-tblite-0.6.0-dev/include/tblite/gcc-16.2.0 -I/nix/store/785xv8rrdiqkjgq6np0zxh54pzdy58sh-multicharge-0.5.0-dev/include -I/nix/store/785xv8rrdiqkjgq6np0zxh54pzdy58sh-multicharge-0.5.0-dev/include/multicharge/gcc-16.2.0 -I/nix/store/m6jv8vp9amqrwf285jyb6sgg5ad116qh-dftd4-4.2.0-dev/include -I/nix/store/m6jv8vp9amqrwf285jyb6sgg5ad116qh-dftd4-4.2.0-dev/include/dftd4 -I/nix/store/fad6mmh5wb6wp0d6gjmkqjqlzl7801xr-cpcm-x-1.1.0-dev/include -I/nix/store/fad6mmh5wb6wp0d6gjmkqjqlzl7801xr-cpcm-x-1.1.0-dev/include/cpx/gcc-16.2.0 -I/nix/store/l8lvcdh6wj0sy8hyffnjj1fnp0m2lfnr-toml-f-0.5.1-dev/include -I/nix/store/l8lvcdh6wj0sy8hyffnjj1fnp0m2lfnr-toml-f-0.5.1-dev/include/toml-f/modules -I/nix/store/km9zhzncpjd5fajjh6mn6mhppl5bx3j8-numsa-0.2.0-dev/include -I/nix/store/km9zhzncpjd5fajjh6mn6mhppl5bx3j8-numsa-0.2.0-dev/include/numsa/gcc-16.2.0 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -fdefault-real-8 -fdefault-double-8 -ffree-line-length-none -fbacktrace -fPIC -fopenmp -pthread -fopenmp -DWITH_TBLITE=1 -DWITH_CPCMX=1 -Jlibxtb.so.6.7.1.p -o libxtb.so.6.7.1.p/src_ptb_integrals.F90.o -c ../src/ptb/integrals.F90
../src/ptb/integrals.F90:28:8:

   28 |    use tblite_integral_native_integrals, only: get_dipole_integrals, overlap_cgto, &amp;
      |        1
Fatal Error: Cannot open module file &#x27;tblite_integral_native_integrals.mod&#x27; for reading at (1): No such file or directory
compilation terminated.
ninja: build stopped: subcommand failed.</pre>
