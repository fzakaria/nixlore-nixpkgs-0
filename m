From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 01.10.02.76 -> 02.02.00.85
Date: Tue, 26 Aug 2025 11:38:45 +0000
Message-ID: <427468.c3223810768@nixpkgs.nixlore.dev>
In-Reply-To: <427468@nixpkgs.nixlore.dev>
References: <427468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427468#issuecomment-3223810768
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427468`
Commit: `0ffc0bd1f4234cf0fd853d591de542326d63c7d0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- bambu-studio
- bambu-studio.debug

---

Error logs: `x86_64-linux`

bambu-studio
<pre>In copy constructor 'boost::tuples::cons<HT, TT>::cons(const boost::tuples::cons<HT, TT>&) [with HT = CGAL::Point_3<CGAL::Epick>; TT = boost::tuples::cons<double, boost::tuples::cons<CGAL::Sign, boost::tuples::null_type> >]',
    inlined from 'boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>::tuple(boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>&&)' at /nix/store/xb9z7s0acbqysiwm89sakcx8wqizbfbi-boost-1.83.0-dev/include/boost/tuple/detail/tuple_basic.hpp:479:7,
    inlined from 'CGAL::SphereC3<CGAL::Epick>::SphereC3(CGAL::SphereC3<CGAL::Epick>&&)' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Cartesian/Sphere_3.h:28:7,
    inlined from 'CGAL::Sphere_3<CGAL::Epick>::Sphere_3(CGAL::Sphere_3<CGAL::Epick>&&)' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Sphere_3.h:31:7,
    inlined from 'constexpr std::pair<_T1, _T2>::pair(_U1&&, _U2&&) [with _U1 = CGAL::Sphere_3<CGAL::Epick>; _U2 = bool; typename std::enable_if<(std::_PCC<true, _T1, _T2>::_MoveConstructiblePair<_U1, _U2>() && std::_PCC<true, _T1, _T2>::_ImplicitlyMoveConvertiblePair<_U1, _U2>()), bool>::type <anonymous> = true; _T1 = CGAL::Sphere_3<CGAL::Epick>; _T2 = bool]' at /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/include/c++/14.3.0/bits/stl_pair.h:882:4,
    inlined from 'constexpr std::pair<typename std::__strip_reference_wrapper<typename std::decay<_Tp>::type>::__type, typename std::__strip_reference_wrapper<typename std::decay<_Tp2>::type>::__type> std::make_pair(_T1&&, _T2&&) [with _T1 = CGAL::Sphere_3<CGAL::Epick>; _T2 = bool]' at /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/include/c++/14.3.0/bits/stl_pair.h:1137:72,
    inlined from 'std::pair<CGAL::Sphere_3<CGAL::Epick>, bool> CGAL::Epic_converter<IK>::operator()(const typename IK::Sphere_3&) const [with IK = CGAL::Simple_cartesian<CGAL::Interval_nt<false> >]' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Epic_converter.h:331:44,
    inlined from 'CGAL::Static_filtered_predicate<AK, FP, EpicP>::result_type CGAL::Static_filtered_predicate<AK, FP, EpicP>::operator()(const A1&, const A2&) const [with A1 = CGAL::Sphere_3<CGAL::Epeck>; A2 = CGAL::Bbox_3; AK = CGAL::Simple_cartesian<CGAL::Interval_nt<false> >; FP = CGAL::Filtered_predicate<CGAL::CommonKernelFunctors::Do_intersect_3<CGAL::Simple_cartesian<__gmp_expr<__mpq_struct [1], __mpq_struct [1]> > >, CGAL::CommonKernelFunctors::Do_intersect_3<CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >, CGAL::Exact_converter<CGAL::Epeck, CGAL::Simple_cartesian<__gmp_expr<__mpq_struct [1], __mpq_struct [1]> > >, CGAL::Approx_converter<CGAL::Epeck, CGAL::Simple_cartesian<CGAL::Interval_nt<false> > >, true>; EpicP = CGAL::internal::Static_filters_predicates::Do_intersect_3<CGAL::Filtered_kernel_base<CGAL::Type_equality_wrapper<CGAL::Cartesian_base_no_ref_count<double, CGAL::Epick>, CGAL::Epick> >, CGAL::internal::Static_filters<CGAL::Filtered_kernel_base<CGAL::Type_equality_wrapper<CGAL::Cartesian_base_no_ref_count<double, CGAL::Epick>, CGAL::Epick> > > >]' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Static_filtered_predicate.h:44:10,
    inlined from 'CGAL::Comparison_result CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Compare_distance::operator()(const Point&, const CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Bounding_box&, const Point&, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive_3<CGAL::Epeck, __gnu_cxx::__normal_iterator<CGAL::Triangle_3<CGAL::Epeck>*, std::vector<CGAL::Triangle_3<CGAL::Epeck> > >, std::integral_constant<bool, false> >; BboxMap = CGAL::Default]' at /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/AABB_traits_3.h:414:11:
/nix/store/xb9z7s0acbqysiwm89sakcx8wqizbfbi-boost-1.83.0-dev/include/boost/tuple/detail/tuple_basic.hpp:314:27: warning: '<unnamed>.CGAL::Sphere_3<CGAL::Epick>::<unnamed>.CGAL::SphereC3<CGAL::Epick>::base.boost::tuples::tuple<CGAL::Point_3<CGAL::Epick>, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type>::<unnamed>.boost::tuples::cons<CGAL::Point_3<CGAL::Epick>, boost::tuples::cons<double, boost::tuples::cons<CGAL::Sign, boost::tuples::null_type> > >::head' may be used uninitialized [-Wmaybe-uninitialized]
  314 |   cons( const cons& u ) : head(u.head), tail(u.tail) {}
      |                           ^~~~~~~~~~~~
In file included from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Static_filtered_predicate.h:15,
                 from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Lazy_kernel.h:18,
                 from /nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Exact_predicates_exact_constructions_kernel.h:27:
/nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Epic_converter.h: In function 'CGAL::Comparison_result CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Compare_distance::operator()(const Point&, const CGAL::AABB_traits_3<GeomTraits, AABBPrimitive, BboxMap>::Bounding_box&, const Point&, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive_3<CGAL::Epeck, __gnu_cxx::__normal_iterator<CGAL::Triangle_3<CGAL::Epeck>*, std::vector<CGAL::Triangle_3<CGAL::Epeck> > >, std::integral_constant<bool, false> >; BboxMap = CGAL::Default]':
/nix/store/hwvc4v07kay0fmpm652kdpzgnj80n6s2-cgal-6.0.1/include/CGAL/Epic_converter.h:331:27: note: '<anonymous>' declared here
  331 |     return std::make_pair(Sphere_3(), false);
      |                           ^~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
