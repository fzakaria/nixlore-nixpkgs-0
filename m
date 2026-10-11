From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 11:40:18 +0000
Message-ID: <572764.rc4241430251@nixpkgs.nixlore.dev>
In-Reply-To: <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev> <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#discussion_r4241430251
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch b/pkgs/development/rocm-modules/rocprofiler-sdk/0006-fix-amd-comgr-resolution.patch
> @@ -137,54 +116,39 @@ index 46feb0cf51..8a8168186e 100644
>  +            GTest::gtest
>               GTest::gtest_main)
>   
> - rocprofiler_add_unit_test(

Upstream changes remove some of the patched lines so this was reassembled manually.
