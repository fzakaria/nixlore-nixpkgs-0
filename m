From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bambu-studio: make this package functional/usable again (various fixes)
Date: Wed, 20 May 2026 12:21:16 +0000
Message-ID: <522161.c4498328786@nixpkgs.nixlore.dev>
In-Reply-To: <522161@nixpkgs.nixlore.dev>
References: <522161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522161#issuecomment-4498328786
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522161`
Commit: `0fb1e5d791c54fdf7b376b5571eb3381647e8ae7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- bambu-studio
- bambu-studio.debug

---

Error logs: `x86_64-linux`

bambu-studio
<pre>In copy constructor &#x27;boost::tuples::cons&lt;HT, TT&gt;::cons(const boost::tuples::cons&lt;HT, TT&gt;&amp;) [with HT = CGAL::Point_3&lt;CGAL::Epick&gt;; TT = boost::tuples::cons&lt;double, boost::tuples::cons&lt;CGAL::Sign, boost::tuples::null_type&gt; &gt;]&#x27;,
    inlined from &#x27;boost::tuples::tuple&lt;CGAL::Point_3&lt;CGAL::Epick&gt;, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type&gt;::tuple(boost::tuples::tuple&lt;CGAL::Point_3&lt;CGAL::Epick&gt;, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type&gt;&amp;&amp;)&#x27; at /nix/store/rrqidcq72c8k62sdh9jn42d1jgjm5ji1-boost-1.83.0-dev/include/boost/tuple/detail/tuple_basic.hpp:479:7,
    inlined from &#x27;CGAL::SphereC3&lt;CGAL::Epick&gt;::SphereC3(CGAL::SphereC3&lt;CGAL::Epick&gt;&amp;&amp;)&#x27; at /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Cartesian/Sphere_3.h:28:7,
    inlined from &#x27;CGAL::Sphere_3&lt;CGAL::Epick&gt;::Sphere_3(CGAL::Sphere_3&lt;CGAL::Epick&gt;&amp;&amp;)&#x27; at /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Sphere_3.h:31:7,
    inlined from &#x27;constexpr std::pair&lt;_T1, _T2&gt;::pair(_U1&amp;&amp;, _U2&amp;&amp;) [with _U1 = CGAL::Sphere_3&lt;CGAL::Epick&gt;; _U2 = bool; typename std::enable_if&lt;(std::_PCC&lt;true, _T1, _T2&gt;::_MoveConstructiblePair&lt;_U1, _U2&gt;() &amp;&amp; std::_PCC&lt;true, _T1, _T2&gt;::_ImplicitlyMoveConvertiblePair&lt;_U1, _U2&gt;()), bool&gt;::type &lt;anonymous&gt; = true; _T1 = CGAL::Sphere_3&lt;CGAL::Epick&gt;; _T2 = bool]&#x27; at /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/bits/stl_pair.h:902:4,
    inlined from &#x27;constexpr std::pair&lt;typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp&gt;::type&gt;::__type, typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp2&gt;::type&gt;::__type&gt; std::make_pair(_T1&amp;&amp;, _T2&amp;&amp;) [with _T1 = CGAL::Sphere_3&lt;CGAL::Epick&gt;; _T2 = bool]&#x27; at /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/bits/stl_pair.h:1169:72,
    inlined from &#x27;std::pair&lt;CGAL::Sphere_3&lt;CGAL::Epick&gt;, bool&gt; CGAL::Epic_converter&lt;IK&gt;::operator()(const typename IK::Sphere_3&amp;) const [with IK = CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt;]&#x27; at /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Epic_converter.h:331:44,
    inlined from &#x27;CGAL::Static_filtered_predicate&lt;AK, FP, EpicP&gt;::result_type CGAL::Static_filtered_predicate&lt;AK, FP, EpicP&gt;::operator()(const A1&amp;, const A2&amp;) const [with A1 = CGAL::Sphere_3&lt;CGAL::Epeck&gt;; A2 = CGAL::Bbox_3; AK = CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt;; FP = CGAL::Filtered_predicate&lt;CGAL::CommonKernelFunctors::Do_intersect_3&lt;CGAL::Simple_cartesian&lt;__gmp_expr&lt;__mpq_struct [1], __mpq_struct [1]&gt; &gt; &gt;, CGAL::CommonKernelFunctors::Do_intersect_3&lt;CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt; &gt;, CGAL::Exact_converter&lt;CGAL::Epeck, CGAL::Simple_cartesian&lt;__gmp_expr&lt;__mpq_struct [1], __mpq_struct [1]&gt; &gt; &gt;, CGAL::Approx_converter&lt;CGAL::Epeck, CGAL::Simple_cartesian&lt;CGAL::Interval_nt&lt;false&gt; &gt; &gt;, true&gt;; EpicP = CGAL::internal::Static_filters_predicates::Do_intersect_3&lt;CGAL::Filtered_kernel_base&lt;CGAL::Type_equality_wrapper&lt;CGAL::Cartesian_base_no_ref_count&lt;double, CGAL::Epick&gt;, CGAL::Epick&gt; &gt;, CGAL::internal::Static_filters&lt;CGAL::Filtered_kernel_base&lt;CGAL::Type_equality_wrapper&lt;CGAL::Cartesian_base_no_ref_count&lt;double, CGAL::Epick&gt;, CGAL::Epick&gt; &gt; &gt; &gt;]&#x27; at /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Static_filtered_predicate.h:44:10,
    inlined from &#x27;CGAL::Comparison_result CGAL::AABB_traits&lt;GeomTraits, AABBPrimitive, BboxMap&gt;::Compare_distance::operator()(const Point&amp;, const CGAL::AABB_traits&lt;GeomTraits, AABBPrimitive, BboxMap&gt;::Bounding_box&amp;, const Point&amp;, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive&lt;CGAL::Epeck, __gnu_cxx::__normal_iterator&lt;CGAL::Triangle_3&lt;CGAL::Epeck&gt;*, std::vector&lt;CGAL::Triangle_3&lt;CGAL::Epeck&gt; &gt; &gt; &gt;; BboxMap = CGAL::Default]&#x27; at /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/AABB_traits.h:420:11:
/nix/store/rrqidcq72c8k62sdh9jn42d1jgjm5ji1-boost-1.83.0-dev/include/boost/tuple/detail/tuple_basic.hpp:314:27: warning: &#x27;&lt;unnamed&gt;.CGAL::Sphere_3&lt;CGAL::Epick&gt;::&lt;unnamed&gt;.CGAL::SphereC3&lt;CGAL::Epick&gt;::base.boost::tuples::tuple&lt;CGAL::Point_3&lt;CGAL::Epick&gt;, double, CGAL::Sign, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type, boost::tuples::null_type&gt;::&lt;unnamed&gt;.boost::tuples::cons&lt;CGAL::Point_3&lt;CGAL::Epick&gt;, boost::tuples::cons&lt;double, boost::tuples::cons&lt;CGAL::Sign, boost::tuples::null_type&gt; &gt; &gt;::head&#x27; may be used uninitialized [-Wmaybe-uninitialized]
  314 |   cons( const cons&amp; u ) : head(u.head), tail(u.tail) {}
      |                           ^~~~~~~~~~~~
In file included from /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Static_filtered_predicate.h:15,
                 from /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Lazy_kernel.h:18,
                 from /nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Exact_predicates_exact_constructions_kernel.h:27:
/nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Epic_converter.h: In function &#x27;CGAL::Comparison_result CGAL::AABB_traits&lt;GeomTraits, AABBPrimitive, BboxMap&gt;::Compare_distance::operator()(const Point&amp;, const CGAL::AABB_traits&lt;GeomTraits, AABBPrimitive, BboxMap&gt;::Bounding_box&amp;, const Point&amp;, CGAL::Tag_false) const [with GeomTraits = CGAL::Epeck; AABBPrimitive = CGAL::AABB_triangle_primitive&lt;CGAL::Epeck, __gnu_cxx::__normal_iterator&lt;CGAL::Triangle_3&lt;CGAL::Epeck&gt;*, std::vector&lt;CGAL::Triangle_3&lt;CGAL::Epeck&gt; &gt; &gt; &gt;; BboxMap = CGAL::Default]&#x27;:
/nix/store/2f2v3gb2ai0vc5gqiiqf8s8h9p5a0iab-cgal-5.6.3/include/CGAL/Epic_converter.h:331:27: note: &#x27;&lt;anonymous&gt;&#x27; declared here
  331 |     return std::make_pair(Sphere_3(), false);
      |                           ^~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
