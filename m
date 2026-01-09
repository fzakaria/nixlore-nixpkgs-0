From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] fresh-editor: init at 0.1.67
Date: Fri, 09 Jan 2026 15:59:46 +0000
Message-ID: <478446.c3729519780@nixpkgs.nixlore.dev>
In-Reply-To: <478446@nixpkgs.nixlore.dev>
References: <478446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478446#issuecomment-3729519780
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-( That did. not work at all:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478446`
Commit: `69e05e5d7f99cc084dd06e4cce182a8db0970ff3`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- fresh-editor

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fresh-editor

---

Error logs: `x86_64-darwin`

fresh-editor
<pre>                temporal_rs::ZonedDateTime::until(temporal_rs::ZonedDateTime const&amp;, temporal_rs::DifferenceSettings) const in libv8-a0e8f358b759e706.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_until_with_provider)
            &quot;_temporal_rs_ZonedDateTime_with&quot;, referenced from:
                temporal_rs::ZonedDateTime::with(temporal_rs::PartialZonedDateTime, std::__Cr::optional&lt;temporal_rs::Disambiguation&gt;, std::__Cr::optional&lt;temporal_rs::OffsetDisambiguation&gt;, std::__Cr::optional&lt;temporal_rs::ArithmeticOverflow&gt;) const in libv8-a0e8f358b759e706.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_with_calendar, _temporal_rs_ZonedDateTime_with_plain_time_and_provider , _temporal_rs_ZonedDateTime_with_timezone_with_provider , _temporal_rs_ZonedDateTime_with_with_provider )
            &quot;_temporal_rs_ZonedDateTime_with_plain_time&quot;, referenced from:
                v8::internal::JSTemporalZonedDateTime::WithPlainTime(v8::internal::Isolate*, v8::internal::DirectHandle&lt;v8::internal::JSTemporalZonedDateTime&gt;, v8::internal::DirectHandle&lt;v8::internal::Object&gt;) in libv8-a0e8f358b759e706.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_with_plain_time_and_provider)
            &quot;_temporal_rs_ZonedDateTime_with_timezone&quot;, referenced from:
                v8::internal::JSTemporalZonedDateTime::WithTimeZone(v8::internal::Isolate*, v8::internal::DirectHandle&lt;v8::internal::JSTemporalZonedDateTime&gt;, v8::internal::DirectHandle&lt;v8::internal::Object&gt;) in libv8-a0e8f358b759e706.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_with_timezone_with_provider)
            &quot;_v8__ModuleRequest__GetPhase&quot;, referenced from:
                deno_core::modules::map::ModuleMap::new_module_from_js_source::hd9fde3a01399b708 in libdeno_core-fd211072786dc642.rlib(deno_core-fd211072786dc642.deno_core.f1f979d43b596a19-cgu.15.rcgu.o)
          ld: symbol(s) not found for architecture x86_64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

warning: `fresh-editor` (bin &quot;fresh&quot;) generated 1 warning
warning: fresh-editor@0.1.67: Generated plugins/lib/fresh.d.ts with 95 ops and 21 interfaces
error: could not compile `fresh-editor` (bin &quot;fresh&quot;) due to 1 previous error; 1 warning emitted</pre>

---

Error logs: `aarch64-darwin`

fresh-editor
<pre>                temporal_rs::ZonedDateTime::until(temporal_rs::ZonedDateTime const&amp;, temporal_rs::DifferenceSettings) const in libv8-980f51e3e8dd3a38.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_until_with_provider)
            &quot;_temporal_rs_ZonedDateTime_with&quot;, referenced from:
                temporal_rs::ZonedDateTime::with(temporal_rs::PartialZonedDateTime, std::__Cr::optional&lt;temporal_rs::Disambiguation&gt;, std::__Cr::optional&lt;temporal_rs::OffsetDisambiguation&gt;, std::__Cr::optional&lt;temporal_rs::ArithmeticOverflow&gt;) const in libv8-980f51e3e8dd3a38.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_with_calendar, _temporal_rs_ZonedDateTime_with_plain_time_and_provider , _temporal_rs_ZonedDateTime_with_timezone_with_provider , _temporal_rs_ZonedDateTime_with_with_provider )
            &quot;_temporal_rs_ZonedDateTime_with_plain_time&quot;, referenced from:
                v8::internal::JSTemporalZonedDateTime::WithPlainTime(v8::internal::Isolate*, v8::internal::DirectHandle&lt;v8::internal::JSTemporalZonedDateTime&gt;, v8::internal::DirectHandle&lt;v8::internal::Object&gt;) in libv8-980f51e3e8dd3a38.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_with_plain_time_and_provider)
            &quot;_temporal_rs_ZonedDateTime_with_timezone&quot;, referenced from:
                v8::internal::JSTemporalZonedDateTime::WithTimeZone(v8::internal::Isolate*, v8::internal::DirectHandle&lt;v8::internal::JSTemporalZonedDateTime&gt;, v8::internal::DirectHandle&lt;v8::internal::Object&gt;) in libv8-980f51e3e8dd3a38.rlib(js-temporal-objects.o)
               (maybe you meant: _temporal_rs_ZonedDateTime_with_timezone_with_provider)
            &quot;_v8__ModuleRequest__GetPhase&quot;, referenced from:
                deno_core::modules::map::ModuleMap::new_module_from_js_source::h9997561c0a3c706d in libdeno_core-8771679a6e9c005b.rlib(deno_core-8771679a6e9c005b.deno_core.4f559258eaafc35d-cgu.10.rcgu.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

warning: `fresh-editor` (bin &quot;fresh&quot;) generated 1 warning
warning: fresh-editor@0.1.67: Generated plugins/lib/fresh.d.ts with 95 ops and 21 interfaces
error: could not compile `fresh-editor` (bin &quot;fresh&quot;) due to 1 previous error; 1 warning emitted</pre>

I suspect this is because the required deno module is too old. @Thatoo if you or someone else has a better explanation I would consider reopening this.
