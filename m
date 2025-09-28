From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 6.0.1 -> 6.0.2
Date: Sun, 28 Sep 2025 19:39:53 +0000
Message-ID: <446945.c3344187834@nixpkgs.nixlore.dev>
In-Reply-To: <446945@nixpkgs.nixlore.dev>
References: <446945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446945#issuecomment-3344187834
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446945`
Commit: `76e4496ddc156ff1a68710395bdbaf50c6912108`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.graph-tool
- python313Packages.graph-tool

  :white_check_mark: 29 packages built:

- appcsxcad
- cgal
- cloudcompare
- csxcad
- gplates
- meshlab
- meshlab-unstable
- openems
- openmvs
- openscad-unstable
- python312Packages.cgal
- python312Packages.cgal.dist
- python312Packages.gudhi
- python312Packages.gudhi.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.cgal
- python313Packages.cgal.dist
- python313Packages.gudhi
- python313Packages.gudhi.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- qcsxcad
- qcsxcad.dev
- sfcgal
- valeronoi

---

Error logs: `x86_64-linux`

python312Packages.graph-tool
<pre>    inlined from 'void* boost::context::detail::fiber_record<Ctx, StackAlloc, Fn>::run(boost::context::detail::fcontext_t) [with Ctx = boost::context::fiber; StackAlloc = boost::context::basic_fixedsize_stack<boost::context::stack_traits>; Fn = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>]' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:157:13,
    inlined from 'void boost::context::detail::fiber_entry(transfer_t) [with Rec = fiber_record<boost::context::fiber, boost::context::basic_fixedsize_stack<boost::context::stack_traits>, boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)> >]' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:97:26:
/nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/coroutine2/detail/state.hpp:70:11: warning: '((boost::coroutines2::detail::state_t*)synthesized.cb_)[4]' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
   70 |     l = l | r;
      |         ~~^~~
In function 'boost::coroutines2::detail::state_t& boost::coroutines2::detail::operator|=(state_t&, state_t)',
    inlined from 'static void boost::coroutines2::detail::push_coroutine<T>::control_block::destroy(boost::coroutines2::detail::push_coroutine<T>::control_block*) [with T = boost::python::api::object]' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/coroutine2/detail/push_control_block_cc.ipp:40:15,
    inlined from 'void boost::coroutines2::detail::push_coroutine<T>::control_block::deallocate() [with T = boost::python::api::object]' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/coroutine2/detail/push_control_block_cc.ipp:127:16,
    inlined from 'boost::coroutines2::detail::push_coroutine<T>::~push_coroutine() [with T = boost::python::api::object]' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/coroutine2/detail/push_coroutine.ipp:53:24,
    inlined from 'boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)> mutable' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/coroutine2/detail/pull_control_block_cc.ipp:104:8,
    inlined from 'constexpr _Res std::__invoke_impl(__invoke_other, _Fn&&, _Args&& ...) [with _Res = boost::context::fiber; _Fn = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>&; _Args = {boost::context::fiber}]' at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/invoke.h:61:67,
    inlined from 'constexpr typename std::__invoke_result<_Functor, _ArgTypes>::type std::__invoke(_Callable&&, _Args&& ...) [with _Callable = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>&; _Args = {boost::context::fiber}]' at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/invoke.h:97:36,
    inlined from 'std::invoke_result_t<_Callable, _Args ...> std::invoke(_Callable&&, _Args&& ...) [with _Callable = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>&; _Args = {boost::context::fiber}]' at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/functional:121:37,
    inlined from 'void* boost::context::detail::fiber_record<Ctx, StackAlloc, Fn>::run(boost::context::detail::fcontext_t) [with Ctx = boost::context::fiber; StackAlloc = boost::context::basic_fixedsize_stack<boost::context::stack_traits>; Fn = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>]' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:157:13,
    inlined from 'void boost::context::detail::fiber_entry(transfer_t) [with Rec = fiber_record<boost::context::fiber, boost::context::basic_fixedsize_stack<boost::context::stack_traits>, boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)> >]' at /nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:97:26:
/nix/store/k778a988kg150dydvdnkbcj2kzi4qzns-boost-1.87.0-dev/include/boost/coroutine2/detail/state.hpp:70:11: warning: '((boost::coroutines2::detail::state_t*)synthesized.cb_)[4]' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
   70 |     l = l | r;
      |         ~~^~~
make[1]: Leaving directory '/build/graph-tool-2.98'
make: *** [Makefile:2261: all] Error 2</pre>

python313Packages.graph-tool
<pre>    inlined from 'void* boost::context::detail::fiber_record<Ctx, StackAlloc, Fn>::run(boost::context::detail::fcontext_t) [with Ctx = boost::context::fiber; StackAlloc = boost::context::basic_fixedsize_stack<boost::context::stack_traits>; Fn = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>]' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:157:13,
    inlined from 'void boost::context::detail::fiber_entry(transfer_t) [with Rec = fiber_record<boost::context::fiber, boost::context::basic_fixedsize_stack<boost::context::stack_traits>, boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)> >]' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:97:26:
/nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/coroutine2/detail/state.hpp:70:11: warning: '((boost::coroutines2::detail::state_t*)synthesized.cb_)[4]' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
   70 |     l = l | r;
      |         ~~^~~
In function 'boost::coroutines2::detail::state_t& boost::coroutines2::detail::operator|=(state_t&, state_t)',
    inlined from 'static void boost::coroutines2::detail::push_coroutine<T>::control_block::destroy(boost::coroutines2::detail::push_coroutine<T>::control_block*) [with T = boost::python::api::object]' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/coroutine2/detail/push_control_block_cc.ipp:40:15,
    inlined from 'void boost::coroutines2::detail::push_coroutine<T>::control_block::deallocate() [with T = boost::python::api::object]' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/coroutine2/detail/push_control_block_cc.ipp:127:16,
    inlined from 'boost::coroutines2::detail::push_coroutine<T>::~push_coroutine() [with T = boost::python::api::object]' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/coroutine2/detail/push_coroutine.ipp:53:24,
    inlined from 'boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)> mutable' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/coroutine2/detail/pull_control_block_cc.ipp:104:8,
    inlined from 'constexpr _Res std::__invoke_impl(__invoke_other, _Fn&&, _Args&& ...) [with _Res = boost::context::fiber; _Fn = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>&; _Args = {boost::context::fiber}]' at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/invoke.h:61:67,
    inlined from 'constexpr typename std::__invoke_result<_Functor, _ArgTypes>::type std::__invoke(_Callable&&, _Args&& ...) [with _Callable = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>&; _Args = {boost::context::fiber}]' at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/invoke.h:97:36,
    inlined from 'std::invoke_result_t<_Callable, _Args ...> std::invoke(_Callable&&, _Args&& ...) [with _Callable = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>&; _Args = {boost::context::fiber}]' at /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/functional:121:37,
    inlined from 'void* boost::context::detail::fiber_record<Ctx, StackAlloc, Fn>::run(boost::context::detail::fcontext_t) [with Ctx = boost::context::fiber; StackAlloc = boost::context::basic_fixedsize_stack<boost::context::stack_traits>; Fn = boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)>]' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:157:13,
    inlined from 'void boost::context::detail::fiber_entry(transfer_t) [with Rec = fiber_record<boost::context::fiber, boost::context::basic_fixedsize_stack<boost::context::stack_traits>, boost::coroutines2::detail::pull_coroutine<boost::python::api::object>::control_block::control_block<boost::context::basic_fixedsize_stack<boost::context::stack_traits>, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&>(boost::context::preallocated, boost::context::basic_fixedsize_stack<boost::context::stack_traits>&&, do_exhaustive_sweep_iter(boost::python::api::object, boost::python::api::object)::<lambda(auto:243&)>&)::<lambda(boost::context::fiber&&)> >]' at /nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/context/fiber_fcontext.hpp:97:26:
/nix/store/8r7y2widn52pjamzxamm2mdy7l5jd9c7-boost-1.87.0-dev/include/boost/coroutine2/detail/state.hpp:70:11: warning: '((boost::coroutines2::detail::state_t*)synthesized.cb_)[4]' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
   70 |     l = l | r;
      |         ~~^~~
make[1]: Leaving directory '/build/graph-tool-2.98'
make: *** [Makefile:2261: all] Error 2</pre>
