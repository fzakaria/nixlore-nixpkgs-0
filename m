From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: 2.38.0 -> 2.43.0, modernize
Date: Mon, 17 Nov 2025 16:58:09 +0000
Message-ID: <461974.c3542934999@nixpkgs.nixlore.dev>
In-Reply-To: <461974@nixpkgs.nixlore.dev>
References: <461974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461974#issuecomment-3542934999
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With #426611 and #461975 applied I repeatedly run into
> 
> ```
> google-cloud-cpp> 99% tests passed, 5 tests failed out of 509
> google-cloud-cpp> 
> google-cloud-cpp> Total Test time (real) =  18.75 sec
> google-cloud-cpp> 
> google-cloud-cpp> The following tests FAILED:
> google-cloud-cpp>          73 - common_grpc_error_delegate_test (Failed)
> google-cloud-cpp>          97 - common_internal_debug_string_status_test (Failed)
> google-cloud-cpp>         400 - spanner_client_test (Failed)
> google-cloud-cpp>         410 - spanner_internal_connection_impl_test (Subprocess aborted)
> google-cloud-cpp>         423 - spanner_internal_status_utils_test (Failed)
> google-cloud-cpp> Errors while running CTest
> ```

I can't reproduce that.
Edit: x86_86-linux, fwiw.
