From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all: 3.9.0 -> 3.10.0
Date: Thu, 28 Aug 2025 21:37:37 +0000
Message-ID: <438036.c3235013640@nixpkgs.nixlore.dev>
In-Reply-To: <438036@nixpkgs.nixlore.dev>
References: <438036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438036#issuecomment-3235013640
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438036`
Commit: `16709a81caddb027b2681d1da99f155082498ca3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gpt4all-cuda

  :white_check_mark: 1 package built:

- gpt4all

---

Error logs: `x86_64-linux`

gpt4all-cuda
<pre>/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/new_allocator.h(190): error: identifier "__is_nothrow_new_constructible" is undefined
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
            ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/new_allocator.h(190): error: type name is not allowed
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                           ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/new_allocator.h(190): error: expected a ")"
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                              ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(107): error: variable template "std::__allocator_traits_base::__has_construct_impl" is not a valid class member template
        static constexpr bool __has_construct_impl = false;
                              ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(110): error: __has_construct_impl is not a template
        __has_construct_impl<_Alloc, _Tp,
        ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(110): error: variable template "std::__allocator_traits_base::_Args" is not a valid class member template
        __has_construct_impl<_Alloc, _Tp,
        ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(115): error: variable template "std::__allocator_traits_base::__has_construct" is not a valid class member template
        static constexpr bool __has_construct
                              ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: variable template "std::__allocator_traits_base::_Tp" is not a valid class member template
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                  ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: a constexpr static data member declaration requires an in-class initializer
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                     ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: expected an identifier
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                       ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: variable template "std::__allocator_traits_base::<error>" is not a valid class member template
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                       ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: a constexpr static data member declaration requires an in-class initializer
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                           ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: variable template "std::__allocator_traits_base::_Args" is not a valid class member template
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                             ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: a constexpr static data member declaration requires an in-class initializer
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                                  ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(116): error: expected a ";"
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                                  ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(121): error: variable template "std::__allocator_traits_base::__has_new_expr" is not a valid class member template
        static constexpr bool __has_new_expr = false;
                              ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(124): error: __has_new_expr is not a template
        __has_new_expr<_Tp, __void_t<__new_expr_t<_Tp, _Args...>>, _Args...>
        ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(124): error: variable template "std::__allocator_traits_base::_Args" is not a valid class member template
        __has_new_expr<_Tp, __void_t<__new_expr_t<_Tp, _Args...>>, _Args...>
        ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(127): error: variable template "std::__allocator_traits_base::__can_construct" is not a valid class member template
        static constexpr bool __can_construct
                              ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(128): error: variable template "std::__allocator_traits_base::_Tp" is not a valid class member template
   = __has_construct<_Alloc, _Tp, _Args...>
                             ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(128): error: a constexpr static data member declaration requires an in-class initializer
   = __has_construct<_Alloc, _Tp, _Args...>
                                ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(128): error: variable template "std::__allocator_traits_base::_Args" is not a valid class member template
   = __has_construct<_Alloc, _Tp, _Args...>
                                  ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(128): error: a constexpr static data member declaration requires an in-class initializer
   = __has_construct<_Alloc, _Tp, _Args...>
                                       ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(128): error: expected a ";"
   = __has_construct<_Alloc, _Tp, _Args...>
                                       ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(377): error: identifier "__can_construct" is undefined
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                 ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(377): error: type name is not allowed
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                                 ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(377): error: too many arguments for alias template "std::__enable_if_t"
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                                              ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(377): error: expected an identifier
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                                                      ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(439): error: identifier "__has_construct" is undefined
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                 ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(439): error: type name is not allowed
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                 ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(439): error: too many arguments for alias template "std::__enable_if_t"
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                              ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(439): error: expected an identifier
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                       ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(439): error: variable template "std::allocator_traits<_Alloc>::<error>" is not a valid class member template
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                       ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(439): error: a constexpr static data member declaration requires an in-class initializer
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                       ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(439): error: expected an identifier
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                         ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(441): error: expected a ";"
   { return noexcept(__a->construct(__p, std::declval<_Args>()...)); }
   ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(445): error: identifier "__has_construct" is undefined
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                  ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(445): error: type name is not allowed
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                  ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(445): error: too many arguments for alias template "std::__enable_if_t"
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                               ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(445): error: expected an identifier
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                        ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(445): error: variable template "std::allocator_traits<_Alloc>::<error>" is not a valid class member template
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                        ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(445): error: a constexpr static data member declaration requires an in-class initializer
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                        ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(445): error: expected an identifier
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                          ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(447): error: expected a ";"
   { return __is_nothrow_new_constructible<_Tp, _Args...>; }
   ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(705): error: identifier "__is_nothrow_new_constructible" is undefined
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
            ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(705): error: type name is not allowed
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                           ^

/nix/store/6f3l72g1c3chlq3ag5hq4mzdxlm3bvhf-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h(705): error: expected a ")"
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                              ^

53 errors detected in the compilation of "/build/source/gpt4all-backend/deps/llama.cpp-mainline/ggml/src/ggml-cuda/argsort.cu"</pre>
