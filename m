From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.12.0 -> 2.13.0
Date: Wed, 20 May 2026 09:11:58 +0000
Message-ID: <518498.c4496584085@nixpkgs.nixlore.dev>
In-Reply-To: <518498@nixpkgs.nixlore.dev>
References: <518498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518498#issuecomment-4496584085
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518498`
Commit: `780f01613dc4f503af3a54ab6ce98f731a37c8a6`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- autofs5
- freeipa
- python313Packages.sss
- python314Packages.sss
- sssd
- sssd.debug
- sssd.dev
- sssd.man

---

Error logs: `x86_64-linux`

sssd
<pre>checking for GDM_PAM_EXTENSIONS... no
configure: gdm-pam-extensions were not found. gdm support
for multiple certificates will not be build.

checking for ldap_search in -lldap... yes
checking for ber_pvt_opt_on in -llber... yes
checking for ldap_control_create... yes
checking for ldap_init_fd... yes
checking for ldap_create_deref_control_value... yes
checking for ldap_parse_derefresponse_control... yes
checking for ldap_derefresponse_free... yes
checking for ldap_is_ldapc_url... no
checking for struct ldap_conncb.lc_arg... yes
checking for LDAPDerefRes... yes
checking for slapd... /nix/store/y0a1gj27dwn848c4yrlafdcha0191iba-openldap-2.6.13/libexec/slapd
checking for ldapmodify... no
checking for PCRE... yes
checking for krb5-config... no
checking for working krb5-config... no
configure: error: Please install MIT kerberos devel package</pre>
