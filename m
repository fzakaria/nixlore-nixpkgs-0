From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Thu, 08 Oct 2026 13:08:47 +0000
Message-ID: <565702.rc4219320268@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.297e02573170@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.297e02573170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4219320268
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
> @@ -0,0 +1,598 @@
> [...]
> +    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
> +        "$(atf_get_srcdir)/data/input-test-file.tiff" \
> +        "$(atf_get_srcdir)/data/input-test-file-4x4.tiff"
> +    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" cat out.tiff
> +}
> +
> +atf_test_case cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same
> +cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {

duplicate name (see line 71)
