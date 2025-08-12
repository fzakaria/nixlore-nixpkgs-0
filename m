From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] kanidm_1_7: init at 1.7.1
Date: Tue, 12 Aug 2025 14:14:49 +0000
Message-ID: <433105.c3179536128@nixpkgs.nixlore.dev>
In-Reply-To: <433105@nixpkgs.nixlore.dev>
References: <433105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433105#issuecomment-3179536128
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this could be a problem...

```
kanidm-aarch64-linux> error: rustc 1.86.0 is not supported by the following packages:
kanidm-aarch64-linux>   daemon@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   daemon@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   daemon@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm-ipa-sync@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm-ldap-sync@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_build_profiles@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_build_profiles@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_build_profiles@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_build_profiles@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_build_profiles@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_client@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_device_flow@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_lib_file_permissions@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_proto@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_proto@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_proto@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_proto@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_proto@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_tools@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_tools@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_tools@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_tools@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_tools@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_common@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_common@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_common@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_int@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_int@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_int@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_int@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_int@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_int@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_unix_int@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidm_utils_users@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_core@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_core@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_core@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_lib@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_lib@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_lib@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_lib_macros@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_testkit@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_testkit@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   kanidmd_testkit@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   nss_kanidm@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   nss_kanidm@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   nss_kanidm@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   orca@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   orca@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   orca@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   pam_kanidm@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   pam_kanidm@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   pam_kanidm@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   scim_proto@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   scim_proto@1.7.1 requires rustc 1.87
kanidm-aarch64-linux>   sketching@1.7.1 requires rustc 1.87
```
