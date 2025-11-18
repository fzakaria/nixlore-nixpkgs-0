From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Tue, 18 Nov 2025 10:43:17 +0000
Message-ID: <426611.c3546855542@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3546855542
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mio-19 thanks for testing! Could you try again now?

```

error: builder for '/nix/store/m5xbf0pplhrjd9qwlxz4m8xcn024brk5-arrow-cpp-22.0.0.drv' failed with exit code 1;
       last 25 log lines:
       >   "google::protobuf::internal::TcParser::FastSR1(google::protobuf::MessageLite*, char const*, google::protobuf::internal::ParseContext*, google::protobuf::internal::TcFieldData, google::protobuf::internal::TcParseTableBase const*, unsigned long long)", referenced from:
       >       orc::proto::Type::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       orc::proto::DataMask::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >   "google::protobuf::internal::TcParser::FastSS1(google::protobuf::MessageLite*, char const*, google::protobuf::internal::ParseContext*, google::protobuf::internal::TcFieldData, google::protobuf::internal::TcParseTableBase const*, unsigned long long)", referenced from:
       >       orc::proto::StringStatistics::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       orc::proto::DecimalStatistics::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       orc::proto::StripeFooter::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       orc::proto::StringPair::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       orc::proto::Type::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       orc::proto::UserMetadataItem::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       orc::proto::DataMask::_table_ in liborc.a(orc-proto-wrapper.cc.o)
       >       ...
       > ld: symbol(s) not found for architecture arm64
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > [840/860] Linking CXX executable release/arrow-substrait-substrait-test
       > [841/860] Linking CXX executable release/parquet-internals-test
       > [842/860] Linking CXX executable release/parquet-encoding-test
       > [843/860] Linking CXX executable release/parquet-reader-test
       > [844/860] Linking CXX executable release/parquet-writer-test
       > [845/860] Linking CXX executable release/parquet-chunker-test
       > [846/860] Linking CXX executable release/parquet-arrow-internals-test
       > [847/860] Building CXX object src/parquet/CMakeFiles/parquet-file-deserialize-test.dir/file_deserialize_test.cc.o
       > [848/860] Building CXX object src/parquet/CMakeFiles/parquet-schema-test.dir/schema_test.cc.o
       > [849/860] Building CXX object src/parquet/CMakeFiles/parquet-arrow-reader-writer-test.dir/arrow/arrow_reader_writer_test.cc.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/m5xbf0pplhrjd9qwlxz4m8xcn024brk5-arrow-cpp-22.0.0.drv'.
```
