From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.11] libaec: 1.1.4 -> 1.1.7
Date: Wed, 03 Jun 2026 07:43:02 +0000
Message-ID: <527056.r4416491796@nixpkgs.nixlore.dev>
In-Reply-To: <527056@nixpkgs.nixlore.dev>
References: <527056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527056#pullrequestreview-4416491796
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be fine. I'm seeing a few failures in nixpkgs-review but it does not seem to be related to this bump.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527056`
Commit: `3d43ef28edfeefbbd85aa9e197bb872a4a23e9bd`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- freecad
- python312Packages.ifcopenshell
- python313Packages.ifcopenshell

  :white_check_mark: 6 packages built:

- cdo
- eccodes
- gnudatalanguage
- libaec
- python312Packages.eccodes
- python313Packages.eccodes

---

python312Packages.ifcopenshell
<pre>    inlined from ‘CGAL::Vector_3&lt;CGAL::Epeck&gt;::Vector_3(const CGAL::Vector_3&lt;CGAL::Epeck&gt;&amp;)’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Vector_3.h:32:7,
    inlined from ‘constexpr std::_Head_base&lt;_Idx, _Head, false&gt;::_Head_base(const _Head&amp;) [with long unsigned int _Idx = 0; _Head = CGAL::Vector_3&lt;CGAL::Epeck&gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/tuple:203:9,
    inlined from ‘constexpr std::_Tuple_impl&lt;_Idx, _Head, _Tail ...&gt;::_Tuple_impl(const _Head&amp;, const _Tail&amp; ...) [with long unsigned int _Idx = 0; _Head = CGAL::Vector_3&lt;CGAL::Epeck&gt;; _Tail = {CGAL::Vector_3&lt;CGAL::Epeck&gt;}]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/tuple:310:44,
    inlined from ‘constexpr std::tuple&lt;_T1, _T2&gt;::tuple(const _T1&amp;, const _T2&amp;) [with bool _Dummy = true; typename std::enable_if&lt;std::_TupleConstraints&lt;_Dummy, _T1, _T2&gt;::__is_implicitly_constructible&lt;const _T1&amp;, const _T2&amp;&gt;(), bool&gt;::type &lt;anonymous&gt; = true; _T1 = CGAL::Vector_3&lt;CGAL::Epeck&gt;; _T2 = CGAL::Vector_3&lt;CGAL::Epeck&gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/tuple:2109:25,
    inlined from ‘CGAL::Lazy_rep_n&lt;AT, ET, AC, EC, E2A, noprune, L&gt;::Lazy_rep_n(const AC&amp;, const EC&amp;, LL&amp;&amp; ...) [with LL = {const CGAL::Vector_3&lt;CGAL::Epeck&gt;&amp;, const CGAL::Vector_3&lt;CGAL::Epeck&gt;&amp;}; AT = CGAL::Interval_nt&lt;false&gt;; ET = boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt;; AC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt; &gt;; EC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt; &gt; &gt;; E2A = CGAL::To_interval&lt;boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt; &gt;; bool noprune = false; L = {CGAL::Vector_3&lt;CGAL::Epeck&gt;, CGAL::Vector_3&lt;CGAL::Epeck&gt;}]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Lazy.h:665:61,
    inlined from ‘CGAL::Lazy_exact_nt&lt;typename std::remove_cv&lt;typename std::remove_reference&lt;decltype (((const CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;*)this)-&gt;CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;::ec(CGAL::exact(CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;::operator()::l)...))&gt;::type&gt;::type&gt; CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;::operator()(const L&amp; ...) const [with L = {CGAL::Vector_3&lt;CGAL::Epeck&gt;, CGAL::Vector_3&lt;CGAL::Epeck&gt;}; LK = CGAL::Epeck; AC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt; &gt;; EC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt; &gt; &gt;]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Lazy.h:1329:16,
    inlined from ‘typename K::FT CGAL::operator*(const Vector_3&lt;R&gt;&amp;, const Vector_3&lt;R&gt;&amp;) [with K = Epeck]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Kernel/global_functions_3.h:1003:52,
    inlined from ‘CGAL::Comparison_result CGAL::TriangulationProjectionTraitsCartesianFunctors::Compare_along_axis&lt;Traits&gt;::operator()(const Point&amp;, const Point&amp;) const [with Traits = CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt;]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Kernel_23/internal/Projection_traits_base_3.h:344:25,
    inlined from ‘bool CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;Traits&gt;::operator()(const Point&amp;, const Point&amp;) const [with Traits = CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt;]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Kernel_23/internal/Projection_traits_base_3.h:367:31,
    inlined from ‘constexpr bool __gnu_cxx::__ops::_Iter_comp_iter&lt;_Compare&gt;::operator()(_Iterator1, _Iterator2) [with _Iterator1 = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, std::vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Iterator2 = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, std::vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Compare = CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/predefined_ops.h:158:30,
    inlined from ‘_RandomAccessIterator std::__unguarded_partition(_RandomAccessIterator, _RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1838:17,
    inlined from ‘_RandomAccessIterator std::__unguarded_partition_pivot(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1857:40,
    inlined from ‘void std::__introsort_loop(_RandomAccessIterator, _RandomAccessIterator, _Size, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Size = long int; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1889:38:
/nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/atomic_base.h:631:34: warning: ‘unsigned int __atomic_fetch_add_4(volatile void*, unsigned int, int)’ writing 4 bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-stringop-overflow-Wstringop-overflow=8;;]
  631 |       { return __atomic_fetch_add(&amp;_M_i, __i, int(__m)); }
      |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
In function ‘void std::__introsort_loop(_RandomAccessIterator, _RandomAccessIterator, _Size, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Size = long int; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’:
cc1plus: note: destination object is likely at address zero
make[1]: *** [CMakeFiles/Makefile2:596: CMakeFiles/geometry_kernel_cgal.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

python313Packages.ifcopenshell
<pre>    inlined from ‘constexpr std::_Head_base&lt;_Idx, _Head, false&gt;::_Head_base(const _Head&amp;) [with long unsigned int _Idx = 0; _Head = CGAL::Vector_3&lt;CGAL::Epeck&gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/tuple:203:9,
    inlined from ‘constexpr std::_Tuple_impl&lt;_Idx, _Head, _Tail ...&gt;::_Tuple_impl(const _Head&amp;, const _Tail&amp; ...) [with long unsigned int _Idx = 0; _Head = CGAL::Vector_3&lt;CGAL::Epeck&gt;; _Tail = {CGAL::Vector_3&lt;CGAL::Epeck&gt;}]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/tuple:310:44,
    inlined from ‘constexpr std::tuple&lt;_T1, _T2&gt;::tuple(const _T1&amp;, const _T2&amp;) [with bool _Dummy = true; typename std::enable_if&lt;std::_TupleConstraints&lt;_Dummy, _T1, _T2&gt;::__is_implicitly_constructible&lt;const _T1&amp;, const _T2&amp;&gt;(), bool&gt;::type &lt;anonymous&gt; = true; _T1 = CGAL::Vector_3&lt;CGAL::Epeck&gt;; _T2 = CGAL::Vector_3&lt;CGAL::Epeck&gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/tuple:2109:25,
    inlined from ‘CGAL::Lazy_rep_n&lt;AT, ET, AC, EC, E2A, noprune, L&gt;::Lazy_rep_n(const AC&amp;, const EC&amp;, LL&amp;&amp; ...) [with LL = {const CGAL::Vector_3&lt;CGAL::Epeck&gt;&amp;, const CGAL::Vector_3&lt;CGAL::Epeck&gt;&amp;}; AT = CGAL::Interval_nt&lt;false&gt;; ET = boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt;; AC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt; &gt;; EC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt; &gt; &gt;; E2A = CGAL::To_interval&lt;boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt; &gt;; bool noprune = false; L = {CGAL::Vector_3&lt;CGAL::Epeck&gt;, CGAL::Vector_3&lt;CGAL::Epeck&gt;}]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Lazy.h:665:61,
    inlined from ‘CGAL::Lazy_exact_nt&lt;typename std::remove_cv&lt;typename std::remove_reference&lt;decltype (((const CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;*)this)-&gt;CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;::ec(CGAL::exact(CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;::operator()::l)...))&gt;::type&gt;::type&gt; CGAL::Lazy_construction_nt&lt;LK, AC, EC&gt;::operator()(const L&amp; ...) const [with L = {CGAL::Vector_3&lt;CGAL::Epeck&gt;, CGAL::Vector_3&lt;CGAL::Epeck&gt;}; LK = CGAL::Epeck; AC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt; &gt;; EC = CGAL::CartesianKernelFunctors::Compute_scalar_product_3&lt;CGAL::Simple_cartesian&lt;boost::multiprecision::number&lt;boost::multiprecision::backends::gmp_rational&gt; &gt; &gt;]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Lazy.h:1329:16,
    inlined from ‘typename K::FT CGAL::operator*(const Vector_3&lt;R&gt;&amp;, const Vector_3&lt;R&gt;&amp;) [with K = Epeck]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Kernel/global_functions_3.h:1003:52,
    inlined from ‘CGAL::Comparison_result CGAL::TriangulationProjectionTraitsCartesianFunctors::Compare_along_axis&lt;Traits&gt;::operator()(const Point&amp;, const Point&amp;) const [with Traits = CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt;]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Kernel_23/internal/Projection_traits_base_3.h:344:25,
    inlined from ‘bool CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;Traits&gt;::operator()(const Point&amp;, const Point&amp;) const [with Traits = CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt;]’ at /nix/store/8ax1naw7wz6ma1j9zc09vqxhv0j91ppx-cgal-5.6.2/include/CGAL/Kernel_23/internal/Projection_traits_base_3.h:367:31,
    inlined from ‘constexpr bool __gnu_cxx::__ops::_Iter_comp_iter&lt;_Compare&gt;::operator()(_Iterator1, _Iterator2) [with _Iterator1 = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, std::vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Iterator2 = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, std::vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Compare = CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/predefined_ops.h:158:30,
    inlined from ‘_RandomAccessIterator std::__unguarded_partition(_RandomAccessIterator, _RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1838:17,
    inlined from ‘_RandomAccessIterator std::__unguarded_partition_pivot(_RandomAccessIterator, _RandomAccessIterator, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1857:40,
    inlined from ‘void std::__introsort_loop(_RandomAccessIterator, _RandomAccessIterator, _Size, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Size = long int; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’ at /nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/stl_algo.h:1889:38:
/nix/store/ipr6y28viyqkhkg58rdvy27m01q5j5nh-gcc-14.3.0/include/c++/14.3.0/bits/atomic_base.h:631:34: warning: ‘unsigned int __atomic_fetch_add_4(volatile void*, unsigned int, int)’ writing 4 bytes into a region of size 0 overflows the destination [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-stringop-overflow-Wstringop-overflow=8;;]
  631 |       { return __atomic_fetch_add(&amp;_M_i, __i, int(__m)); }
      |                ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~
In function ‘void std::__introsort_loop(_RandomAccessIterator, _RandomAccessIterator, _Size, _Compare) [with _RandomAccessIterator = __gnu_cxx::__normal_iterator&lt;CGAL::Point_3&lt;CGAL::Epeck&gt;*, vector&lt;CGAL::Point_3&lt;CGAL::Epeck&gt; &gt; &gt;; _Size = long int; _Compare = __gnu_cxx::__ops::_Iter_comp_iter&lt;CGAL::TriangulationProjectionTraitsCartesianFunctors::Less_xy_along_axis&lt;CGAL::Projection_traits_base_3&lt;CGAL::Epeck&gt; &gt; &gt;]’:
cc1plus: note: destination object is likely at address zero
make[1]: *** [CMakeFiles/Makefile2:596: CMakeFiles/geometry_kernel_cgal.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:564: CMakeFiles/IfcParse.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
