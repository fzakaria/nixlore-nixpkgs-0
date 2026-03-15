From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ntpd-rs
Date: Sun, 15 Mar 2026 19:47:15 +0000
Message-ID: <497682.c4063760387@nixpkgs.nixlore.dev>
In-Reply-To: <497682@nixpkgs.nixlore.dev>
References: <497682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497682#issuecomment-4063760387
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seeing the same

```
       > called `Result::unwrap()` on an `Err` value: IO(Custom { kind: InvalidData, error: InvalidCertificate(ExpiredContext { time: UnixTime(1773603775), not_after: UnixTime(1772183232) }) })
       >
       > ---- nts::tests::test_keyexchange_roundtrip_supports stdout ----
       >
       > thread 'nts::tests::test_keyexchange_roundtrip_supports' (4031) panicked at ntp-proto/src/nts/mod.rs:1665:18:
       > called `Result::unwrap()` on an `Err` value: Custom { kind: InvalidData, error: InvalidCertificate(ExpiredContext { time: UnixTime(1773603775), not_after: UnixTime(1772183232) }) }
       >
       >
       > failures:
       >     nts::tests::test_key_exchange_roundtrip_no_cookies
       >     nts::tests::test_keyexchange_fixed_key_no_permission
       >     nts::tests::test_keyexchange_roundtrip_fixed_key
       >     nts::tests::test_keyexchange_roundtrip_fixed_key_keep_alive
       >     nts::tests::test_keyexchange_roundtrip_fixed_key_no_permit
       >     nts::tests::test_keyexchange_roundtrip_no_proto_overlap
       >     nts::tests::test_keyexchange_roundtrip_no_upgrade_possible
       >     nts::tests::test_keyexchange_roundtrip_supports
       >     nts::tests::test_keyexchange_roundtrip_upgrading
       >     nts::tests::test_keyexchange_roundtrip_v4
       >     nts::tests::test_keyexchange_roundtrip_v5
       >     nts::tests::test_keyexchange_supports_no_permission
       >
       > test result: FAILED. 229 passed; 12 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.28s
```
