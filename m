From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typesense: 29.0 -> 30.2; python3Packages.typesense: 1.3.0 -> 2.0.0
Date: Mon, 30 Mar 2026 09:27:40 +0000
Message-ID: <503394.rc3008602947@nixpkgs.nixlore.dev>
In-Reply-To: <503394.patch.5f00f710c1b2@nixpkgs.nixlore.dev>
References: <503394@nixpkgs.nixlore.dev> <503394.patch.5f00f710c1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503394#discussion_r3008602947
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/0003-tests-fix-endpoint-path.patch b/pkgs/development/python-modules/typesense/0003-tests-fix-endpoint-path.patch
> @@ -0,0 +1,170 @@
> [...]
> +
> +@@ -166,7 +165,8 @@ def test_get_missing_synonym_async(fake_async_synonyms) -> None:
> +     assert synonym.synonym_id == "company_synonym"
> +     assert_match_object(synonym.api_call, fake_async_synonyms.api_call)
> +     assert_object_lists_match(
> +-        synonym.api_call.node_manager.nodes, fake_async_synonyms.api_call.node_manager.nodes
> ++        synonym.api_call.node_manager.nodes,
> ++        fake_async_synonyms.api_call.node_manager.nodes,

This patch contains some style changes, which aren't important for the fix.
