From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-7_0: modernize, 7.0.26 -> 7.0.28
Date: Sat, 27 Dec 2025 03:15:24 +0000
Message-ID: <471239.c3693610490@nixpkgs.nixlore.dev>
In-Reply-To: <471239@nixpkgs.nixlore.dev>
References: <471239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471239#issuecomment-3693610490
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471239`
Commit: `da9d56b6abf186309fa2644ec17f0e10820e9288`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mongodb (mongodb-7_0)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mongodb (mongodb-7_0)

---

Error logs: `x86_64-darwin`

mongodb
<pre>Generating build/nixos/mongo/db/query/find_command_gen.cpp
In file included from src/mongo/db/repl/wait_for_majority_service.cpp:33:
In file included from src/mongo/db/repl/wait_for_majority_service.h:32:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:2175:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/functional:552:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/boyer_moore_searcher.h:27:
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:985:60: error: arithmetic on a pointer to an incomplete type 'mongo::Value'
  985 |       __alloc_traits::destroy(__alloc(), std::__to_address(--__soon_to_be_end));
      |                                                            ^ ~~~~~~~~~~~~~~~~
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:979:5: note: in instantiation of member function 'std::vector<mongo::Value>::__base_destruct_at_end' requested here
  979 |     __base_destruct_at_end(this->__begin_);
      |     ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:530:16: note: in instantiation of member function 'std::vector<mongo::Value>::__clear' requested here
  530 |         __vec_.__clear();
      |                ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
In file included from src/mongo/db/repl/wait_for_majority_service.cpp:33:
In file included from src/mongo/db/repl/wait_for_majority_service.h:32:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:587:
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/allocator.h:132:50: error: invalid application of 'sizeof' to an incomplete type 'mongo::Value'
  132 |       std::__libcpp_deallocate((void*)__p, __n * sizeof(_Tp), _LIBCPP_ALIGNOF(_Tp));
      |                                                  ^~~~~~~~~~~
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/allocator_traits.h:312:9: note: in instantiation of member function 'std::allocator<mongo::Value>::deallocate' requested here
  312 |     __a.deallocate(__p, __n);
      |         ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:532:25: note: in instantiation of member function 'std::allocator_traits<std::allocator<mongo::Value>>::deallocate' requested here
  532 |         __alloc_traits::deallocate(__vec_.__alloc(), __vec_.__begin_, __vec_.capacity());
      |                         ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
In file included from src/mongo/db/repl/wait_for_majority_service.cpp:33:
In file included from src/mongo/db/repl/wait_for_majority_service.h:32:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:2175:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/functional:552:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/boyer_moore_searcher.h:27:
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:638:47: error: arithmetic on a pointer to an incomplete type 'mongo::Value'
  638 |     return static_cast<size_type>(__end_cap() - this->__begin_);
      |                                   ~~~~~~~~~~~ ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:532:78: note: in instantiation of member function 'std::vector<mongo::Value>::capacity' requested here
  532 |         __alloc_traits::deallocate(__vec_.__alloc(), __vec_.__begin_, __vec_.capacity());
      |                                                                              ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
Generating build/nixos/mongo/db/query/tailable_mode_gen.cpp
Generating build/nixos/mongo/db/repl/oplog_entry_gen.cpp
Generating build/nixos/mongo/db/repl/repl_set_config_params_gen.cpp
In file included from src/mongo/db/repl/wait_for_majority_service.cpp:33:
In file included from src/mongo/db/repl/wait_for_majority_service.h:32:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:574:
In file included from /nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:13:
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/comp.h:24:16: error: invalid operands to binary expression ('const mongo::SSLX509Name::Entry' and 'const mongo::SSLX509Name::Entry')
   24 |     return __x == __y;
      |            ~~~ ^  ~~~
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:41:10: note: in instantiation of function template specialization 'std::__equal_to::operator()<mongo::SSLX509Name::Entry, mongo::SSLX509Name::Entry>' requested here
   41 |     if (!__pred(*__first1, *__first2))
      |          ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:60:15: note: in instantiation of function template specialization 'std::__equal_iter_impl<const mongo::SSLX509Name::Entry *, const mongo::SSLX509Name::Entry *, std::__equal_to>' requested here
   60 |   return std::__equal_iter_impl(
      |               ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:67:15: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const mongo::SSLX509Name::Entry *>, std::__wrap_iter<const mongo::SSLX509Name::Entry *>, std::__equal_to>' requested here
   67 |   return std::equal(__first1, __last1, __first2, __equal_to());
      |               ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:2909:37: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const mongo::SSLX509Name::Entry *>, std::__wrap_iter<const mongo::SSLX509Name::Entry *>>' requested here
 2909 |   return __sz == __y.size() && std::equal(__x.begin(), __x.end(), __y.begin());
      |                                     ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/comp.h:24:16: note: in instantiation of function template specialization 'std::__1::operator==<mongo::SSLX509Name::Entry, std::allocator<mongo::SSLX509Name::Entry>>' requested here
   24 |     return __x == __y;
      |                ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:41:10: note: in instantiation of function template specialization 'std::__equal_to::operator()<std::vector<mongo::SSLX509Name::Entry>, std::vector<mongo::SSLX509Name::Entry>>' requested here
   41 |     if (!__pred(*__first1, *__first2))
      |          ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:60:15: note: in instantiation of function template specialization 'std::__equal_iter_impl<const std::vector<mongo::SSLX509Name::Entry> *, const std::vector<mongo::SSLX509Name::Entry> *, std::__equal_to>' requested here
   60 |   return std::__equal_iter_impl(
      |               ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:67:15: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>, std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>, std::__equal_to>' requested here
   67 |   return std::equal(__first1, __last1, __first2, __equal_to());
      |               ^
/nix/store/1mzb0lbliqa5spskrmwj6qxv2gpi9gwx-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:2909:37: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>, std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>>' requested here
 2909 |   return __sz == __y.size() && std::equal(__x.begin(), __x.end(), __y.begin());
      |                                     ^
src/mongo/util/net/ssl_types.h:84:29: note: in instantiation of function template specialization 'std::__1::operator==<std::vector<mongo::SSLX509Name::Entry>, std::allocator<std::vector<mongo::SSLX509Name::Entry>>>' requested here
   84 |         return lhs._entries == rhs._entries;
      |                             ^
src/mongo/base/string_data.h:195:16: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'StringData' for 1st argument
  195 | constexpr bool operator==(StringData lhs, StringData rhs) {
      |                ^          ~~~~~~~~~~~~~~
src/mongo/platform/decimal128.h:632:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const Decimal128' for 1st argument
  632 | inline bool operator==(const Decimal128& lhs, const Decimal128& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~
src/mongo/bson/oid.h:262:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const OID' for 1st argument
  262 | inline bool operator==(const OID& lhs, const OID& rhs) {
      |             ^          ~~~~~~~~~~~~~~
src/mongo/db/tenant_id.h:116:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const TenantId' for 1st argument
  116 | inline bool operator==(const TenantId& lhs, const TenantId& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/util/net/cidr.h:123:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const CIDR' for 1st argument
  123 | inline bool operator==(const CIDR& lhs, const CIDR& rhs) {
      |             ^          ~~~~~~~~~~~~~~~
src/mongo/db/logical_time.h:103:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const LogicalTime' for 1st argument
  103 | inline bool operator==(const LogicalTime& l, const LogicalTime& r) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:311:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'HashedFieldName' for 1st argument
  311 | inline bool operator==(HashedFieldName lhs, StringData rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:311:13: note: candidate function (with reversed parameter order) not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'StringData' for 1st argument
  311 | inline bool operator==(HashedFieldName lhs, StringData rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:315:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'StringData' for 1st argument
  315 | inline bool operator==(StringData lhs, HashedFieldName rhs) {
      |             ^          ~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:315:13: note: candidate function (with reversed parameter order) not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'HashedFieldName' for 1st argument
  315 | inline bool operator==(StringData lhs, HashedFieldName rhs) {
      |             ^          ~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:319:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'HashedFieldName' for 1st argument
  319 | inline bool operator==(HashedFieldName lhs, HashedFieldName rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document.h:443:37: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const Document' for 1st argument
  443 | inline Document::DeferredComparison operator==(const Document& lhs, const Document& rhs) {
      |                                     ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/pipeline/field_path.h:202:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const FieldPath' for 1st argument
  202 | inline bool operator==(const FieldPath& lhs, const FieldPath& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~
src/mongo/db/session/logical_session_id.h:63:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const LogicalSessionId' for 1st argument
   63 | inline bool operator==(const LogicalSessionId& lhs, const LogicalSessionId& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mongo/db/session/logical_session_id.h:72:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const LogicalSessionRecord' for 1st argument
   72 | inline bool operator==(const LogicalSessionRecord& lhs, const LogicalSessionRecord& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mongo/db/session/logical_session_id.h:190:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const TxnNumberAndRetryCounter' for 1st argument
  190 | inline bool operator==(const TxnNumberAndRetryCounter& l, const TxnNumberAndRetryCounter& r) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mongo/util/net/ssl_types.h:83:17: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const SSLX509Name' for 1st argument
   83 |     friend bool operator==(const SSLX509Name& lhs, const SSLX509Name& rhs) {
      |                 ^          ~~~~~~~~~~~~~~~~~~~~~~
src/mongo/base/status_with.h:203:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  203 | bool operator==(const StatusWith<T>& sw, const T& val) {
      |      ^
src/mongo/base/status_with.h:208:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  208 | bool operator==(const T& val, const StatusWith<T>& sw) {
      |      ^
src/mongo/base/status_with.h:227:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  227 | bool operator==(const StatusWith<T>& sw, const Status& status) {
      |      ^
src/mongo/base/status_with.h:232:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  232 | bool operator==(const Status& status, const StatusWith<T>& sw) {
      |      ^
src/mongo/base/status_with.h:251:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  251 | bool operator==(const StatusWith<T>& sw, ErrorCodes::Error code) {
      |      ^
src/mongo/base/status_with.h:256:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  256 | bool operator==(ErrorCodes::Error code, const StatusWith<T>& sw) {
      |      ^
src/mongo/util/duration.h:405:16: note: candidate template ignored: could not match 'const Duration<LhsPeriod>' against 'const mongo::SSLX509Name::Entry'
  405 | constexpr bool operator==(const Duration<LhsPeriod>& lhs, const Duration<RhsPeriod>& rhs) {
      |                ^
src/mongo/util/functional.h:299:6: note: candidate template ignored: could not match 'const unique_function<Signature>' against 'const mongo::SSLX509Name::Entry'
  299 | bool operator==(const unique_function<Signature>& lhs, std::nullptr_t) noexcept {
      |      ^
src/mongo/util/functional.h:309:6: note: candidate template ignored: could not match 'const unique_function<Signature>' against 'const mongo::SSLX509Name::Entry'
  309 | bool operator==(std::nullptr_t, const unique_function<Signature>& rhs) noexcept {
      |      ^
Generating build/nixos/mongo/db/pipeline/storage_stats_spec_gen.cpp
Generating build/nixos/mongo/db/pipeline/aggregate_command_gen.cpp
Generating build/nixos/mongo/s/database_version_gen.cpp
Generating build/nixos/mongo/db/pipeline/legacy_runtime_constants_gen.cpp
Generating build/nixos/mongo/db/catalog/collection_options_gen.cpp
Generating build/nixos/mongo/db/ops/single_write_result_gen.cpp
Generating build/nixos/mongo/crypto/fle_stats_gen.cpp
Generating build/nixos/mongo/db/generic_cursor_gen.cpp
Generating build/nixos/mongo/client/client_api_version_parameters_gen.cpp
Generating build/nixos/mongo/db/api_parameters_gen.cpp
Generating build/nixos/mongo/db/repl/repl_set_config_gen.cpp
4 errors generated.
scons: *** [build/nixos/mongo/db/repl/wait_for_majority_service.o] Error 1
scons: building terminated because of errors.
build/nixos/mongo/db/repl/wait_for_majority_service.o failed: Error 1</pre>

---

Error logs: `aarch64-darwin`

mongodb
<pre>In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/boyer_moore_searcher.h:27:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:985:60: error: arithmetic on a pointer to an incomplete type 'mongo::Value'
  985 |       __alloc_traits::destroy(__alloc(), std::__to_address(--__soon_to_be_end));
      |                                                            ^ ~~~~~~~~~~~~~~~~
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:979:5: note: in instantiation of member function 'std::vector<mongo::Value>::__base_destruct_at_end' requested here
  979 |     __base_destruct_at_end(this->__begin_);
      |     ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:530:16: note: in instantiation of member function 'std::vector<mongo::Value>::__clear' requested here
  530 |         __vec_.__clear();
      |                ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
In file included from src/mongo/db/query/query_shape/serialization_options.cpp:30:
In file included from src/mongo/db/query/query_shape/serialization_options.h:31:
In file included from src/mongo/base/string_data.h:32:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/algorithm:1842:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/for_each.h:16:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__ranges/movable_box.h:21:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/optional:1294:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/memory:940:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/allocator.h:132:50: error: invalid application of 'sizeof' to an incomplete type 'mongo::Value'
  132 |       std::__libcpp_deallocate((void*)__p, __n * sizeof(_Tp), _LIBCPP_ALIGNOF(_Tp));
      |                                                  ^~~~~~~~~~~
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/allocator_traits.h:312:9: note: in instantiation of member function 'std::allocator<mongo::Value>::deallocate' requested here
  312 |     __a.deallocate(__p, __n);
      |         ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:532:25: note: in instantiation of member function 'std::allocator_traits<std::allocator<mongo::Value>>::deallocate' requested here
  532 |         __alloc_traits::deallocate(__vec_.__alloc(), __vec_.__begin_, __vec_.capacity());
      |                         ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
In file included from src/mongo/db/query/query_shape/serialization_options.cpp:30:
In file included from src/mongo/db/query/query_shape/serialization_options.h:31:
In file included from src/mongo/base/string_data.h:39:
In file included from src/third_party/fmt/dist/include/fmt/format.h:44:
In file included from src/third_party/fmt/dist/include/fmt/core.h:13:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/functional:552:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/boyer_moore_searcher.h:27:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:638:47: error: arithmetic on a pointer to an incomplete type 'mongo::Value'
  638 |     return static_cast<size_type>(__end_cap() - this->__begin_);
      |                                   ~~~~~~~~~~~ ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:532:78: note: in instantiation of member function 'std::vector<mongo::Value>::capacity' requested here
  532 |         __alloc_traits::deallocate(__vec_.__alloc(), __vec_.__begin_, __vec_.capacity());
      |                                                                              ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
In file included from src/mongo/db/query/optimizer/cascades/implementers.cpp:30:
In file included from src/mongo/db/query/optimizer/cascades/implementers.h:32:
In file included from src/mongo/db/query/optimizer/cascades/memo.h:32:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:2175:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/functional:552:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/boyer_moore_searcher.h:27:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:985:60: error: arithmetic on a pointer to an incomplete type 'mongo::Value'
  985 |       __alloc_traits::destroy(__alloc(), std::__to_address(--__soon_to_be_end));
      |                                                            ^ ~~~~~~~~~~~~~~~~
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:979:5: note: in instantiation of member function 'std::vector<mongo::Value>::__base_destruct_at_end' requested here
  979 |     __base_destruct_at_end(this->__begin_);
      |     ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:530:16: note: in instantiation of member function 'std::vector<mongo::Value>::__clear' requested here
  530 |         __vec_.__clear();
      |                ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
In file included from src/mongo/db/query/optimizer/cascades/implementers.cpp:30:
In file included from src/mongo/db/query/optimizer/cascades/implementers.h:32:
In file included from src/mongo/db/query/optimizer/cascades/memo.h:32:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:587:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/allocator.h:132:50: error: invalid application of 'sizeof' to an incomplete type 'mongo::Value'
  132 |       std::__libcpp_deallocate((void*)__p, __n * sizeof(_Tp), _LIBCPP_ALIGNOF(_Tp));
      |                                                  ^~~~~~~~~~~
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__memory/allocator_traits.h:312:9: note: in instantiation of member function 'std::allocator<mongo::Value>::deallocate' requested here
  312 |     __a.deallocate(__p, __n);
      |         ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:532:25: note: in instantiation of member function 'std::allocator_traits<std::allocator<mongo::Value>>::deallocate' requested here
  532 |         __alloc_traits::deallocate(__vec_.__alloc(), __vec_.__begin_, __vec_.capacity());
      |                         ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
In file included from src/mongo/db/query/optimizer/cascades/implementers.cpp:30:
In file included from src/mongo/db/query/optimizer/cascades/implementers.h:32:
In file included from src/mongo/db/query/optimizer/cascades/memo.h:32:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:2175:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/functional:552:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/boyer_moore_searcher.h:27:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:638:47: error: arithmetic on a pointer to an incomplete type 'mongo::Value'
  638 |     return static_cast<size_type>(__end_cap() - this->__begin_);
      |                                   ~~~~~~~~~~~ ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:532:78: note: in instantiation of member function 'std::vector<mongo::Value>::capacity' requested here
  532 |         __alloc_traits::deallocate(__vec_.__alloc(), __vec_.__begin_, __vec_.capacity());
      |                                                                              ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:541:67: note: in instantiation of member function 'std::vector<mongo::Value>::__destroy_vector::operator()' requested here
  541 |   _LIBCPP_CONSTEXPR_SINCE_CXX20 _LIBCPP_HIDE_FROM_ABI ~vector() { __destroy_vector (*this)(); }
      |                                                                   ^
src/mongo/db/exec/document_value/value_internal.h:54:5: note: in instantiation of member function 'std::vector<mongo::Value>::~vector' requested here
   54 |     RCVector() {}
      |     ^
src/mongo/db/exec/document_value/value_internal.h:48:7: note: forward declaration of 'mongo::Value'
   48 | class Value;
      |       ^
3 errors generated.
scons: *** [build/nixos/mongo/db/query/query_shape/serialization_options.o] Error 1
In file included from src/mongo/db/query/optimizer/cascades/implementers.cpp:30:
In file included from src/mongo/db/query/optimizer/cascades/implementers.h:32:
In file included from src/mongo/db/query/optimizer/cascades/memo.h:32:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/map:574:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:13:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/comp.h:24:16: error: invalid operands to binary expression ('const mongo::SSLX509Name::Entry' and 'const mongo::SSLX509Name::Entry')
   24 |     return __x == __y;
      |            ~~~ ^  ~~~
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:41:10: note: in instantiation of function template specialization 'std::__equal_to::operator()<mongo::SSLX509Name::Entry, mongo::SSLX509Name::Entry>' requested here
   41 |     if (!__pred(*__first1, *__first2))
      |          ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:60:15: note: in instantiation of function template specialization 'std::__equal_iter_impl<const mongo::SSLX509Name::Entry *, const mongo::SSLX509Name::Entry *, std::__equal_to>' requested here
   60 |   return std::__equal_iter_impl(
      |               ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:67:15: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const mongo::SSLX509Name::Entry *>, std::__wrap_iter<const mongo::SSLX509Name::Entry *>, std::__equal_to>' requested here
   67 |   return std::equal(__first1, __last1, __first2, __equal_to());
      |               ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:2909:37: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const mongo::SSLX509Name::Entry *>, std::__wrap_iter<const mongo::SSLX509Name::Entry *>>' requested here
 2909 |   return __sz == __y.size() && std::equal(__x.begin(), __x.end(), __y.begin());
      |                                     ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/comp.h:24:16: note: in instantiation of function template specialization 'std::__1::operator==<mongo::SSLX509Name::Entry, std::allocator<mongo::SSLX509Name::Entry>>' requested here
   24 |     return __x == __y;
      |                ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:41:10: note: in instantiation of function template specialization 'std::__equal_to::operator()<std::vector<mongo::SSLX509Name::Entry>, std::vector<mongo::SSLX509Name::Entry>>' requested here
   41 |     if (!__pred(*__first1, *__first2))
      |          ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:60:15: note: in instantiation of function template specialization 'std::__equal_iter_impl<const std::vector<mongo::SSLX509Name::Entry> *, const std::vector<mongo::SSLX509Name::Entry> *, std::__equal_to>' requested here
   60 |   return std::__equal_iter_impl(
      |               ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__algorithm/equal.h:67:15: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>, std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>, std::__equal_to>' requested here
   67 |   return std::equal(__first1, __last1, __first2, __equal_to());
      |               ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/vector:2909:37: note: in instantiation of function template specialization 'std::equal<std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>, std::__wrap_iter<const std::vector<mongo::SSLX509Name::Entry> *>>' requested here
 2909 |   return __sz == __y.size() && std::equal(__x.begin(), __x.end(), __y.begin());
      |                                     ^
src/mongo/util/net/ssl_types.h:84:29: note: in instantiation of function template specialization 'std::__1::operator==<std::vector<mongo::SSLX509Name::Entry>, std::allocator<std::vector<mongo::SSLX509Name::Entry>>>' requested here
   84 |         return lhs._entries == rhs._entries;
      |                             ^
src/mongo/base/string_data.h:195:16: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'StringData' for 1st argument
  195 | constexpr bool operator==(StringData lhs, StringData rhs) {
      |                ^          ~~~~~~~~~~~~~~
src/mongo/platform/decimal128.h:632:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const Decimal128' for 1st argument
  632 | inline bool operator==(const Decimal128& lhs, const Decimal128& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~
src/mongo/bson/oid.h:262:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const OID' for 1st argument
  262 | inline bool operator==(const OID& lhs, const OID& rhs) {
      |             ^          ~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:311:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'HashedFieldName' for 1st argument
  311 | inline bool operator==(HashedFieldName lhs, StringData rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:311:13: note: candidate function (with reversed parameter order) not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'StringData' for 1st argument
  311 | inline bool operator==(HashedFieldName lhs, StringData rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:315:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'StringData' for 1st argument
  315 | inline bool operator==(StringData lhs, HashedFieldName rhs) {
      |             ^          ~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:315:13: note: candidate function (with reversed parameter order) not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'HashedFieldName' for 1st argument
  315 | inline bool operator==(StringData lhs, HashedFieldName rhs) {
      |             ^          ~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document_internal.h:319:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'HashedFieldName' for 1st argument
  319 | inline bool operator==(HashedFieldName lhs, HashedFieldName rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/exec/document_value/document.h:443:37: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const Document' for 1st argument
  443 | inline Document::DeferredComparison operator==(const Document& lhs, const Document& rhs) {
      |                                     ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/db/tenant_id.h:116:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const TenantId' for 1st argument
  116 | inline bool operator==(const TenantId& lhs, const TenantId& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~
src/mongo/util/net/cidr.h:123:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const CIDR' for 1st argument
  123 | inline bool operator==(const CIDR& lhs, const CIDR& rhs) {
      |             ^          ~~~~~~~~~~~~~~~
src/mongo/db/logical_time.h:103:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const LogicalTime' for 1st argument
  103 | inline bool operator==(const LogicalTime& l, const LogicalTime& r) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~
src/mongo/db/pipeline/field_path.h:202:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const FieldPath' for 1st argument
  202 | inline bool operator==(const FieldPath& lhs, const FieldPath& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~
src/mongo/db/session/logical_session_id.h:63:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const LogicalSessionId' for 1st argument
   63 | inline bool operator==(const LogicalSessionId& lhs, const LogicalSessionId& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mongo/db/session/logical_session_id.h:72:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const LogicalSessionRecord' for 1st argument
   72 | inline bool operator==(const LogicalSessionRecord& lhs, const LogicalSessionRecord& rhs) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mongo/db/session/logical_session_id.h:190:13: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const TxnNumberAndRetryCounter' for 1st argument
  190 | inline bool operator==(const TxnNumberAndRetryCounter& l, const TxnNumberAndRetryCounter& r) {
      |             ^          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mongo/util/net/ssl_types.h:83:17: note: candidate function not viable: no known conversion from 'const mongo::SSLX509Name::Entry' to 'const SSLX509Name' for 1st argument
   83 |     friend bool operator==(const SSLX509Name& lhs, const SSLX509Name& rhs) {
      |                 ^          ~~~~~~~~~~~~~~~~~~~~~~
src/mongo/base/status_with.h:203:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  203 | bool operator==(const StatusWith<T>& sw, const T& val) {
      |      ^
src/mongo/base/status_with.h:208:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  208 | bool operator==(const T& val, const StatusWith<T>& sw) {
      |      ^
src/mongo/base/status_with.h:227:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  227 | bool operator==(const StatusWith<T>& sw, const Status& status) {
      |      ^
src/mongo/base/status_with.h:232:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  232 | bool operator==(const Status& status, const StatusWith<T>& sw) {
      |      ^
src/mongo/base/status_with.h:251:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  251 | bool operator==(const StatusWith<T>& sw, ErrorCodes::Error code) {
      |      ^
src/mongo/base/status_with.h:256:6: note: candidate template ignored: could not match 'const StatusWith<T>' against 'const mongo::SSLX509Name::Entry'
  256 | bool operator==(ErrorCodes::Error code, const StatusWith<T>& sw) {
      |      ^
src/mongo/util/duration.h:405:16: note: candidate template ignored: could not match 'const Duration<LhsPeriod>' against 'const mongo::SSLX509Name::Entry'
  405 | constexpr bool operator==(const Duration<LhsPeriod>& lhs, const Duration<RhsPeriod>& rhs) {
      |                ^
src/mongo/util/functional.h:299:6: note: candidate template ignored: could not match 'const unique_function<Signature>' against 'const mongo::SSLX509Name::Entry'
  299 | bool operator==(const unique_function<Signature>& lhs, std::nullptr_t) noexcept {
      |      ^
src/mongo/util/functional.h:309:6: note: candidate template ignored: could not match 'const unique_function<Signature>' against 'const mongo::SSLX509Name::Entry'
  309 | bool operator==(std::nullptr_t, const unique_function<Signature>& rhs) noexcept {
      |      ^
4 errors generated.
scons: *** [build/nixos/mongo/db/query/optimizer/cascades/implementers.o] Error 1
scons: building terminated because of errors.
build/nixos/mongo/db/query/query_shape/serialization_options.o failed: Error 1
build/nixos/mongo/db/query/optimizer/cascades/implementers.o failed: Error 1</pre>
