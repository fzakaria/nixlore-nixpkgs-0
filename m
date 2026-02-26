From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-ldap3: remove setuptools pkg_resources usage
Date: Thu, 26 Feb 2026 01:22:06 +0000
Message-ID: <494053.rc2856365081@nixpkgs.nixlore.dev>
In-Reply-To: <494053.patch.b19ef2684a48@nixpkgs.nixlore.dev>
References: <494053@nixpkgs.nixlore.dev> <494053.patch.b19ef2684a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494053#discussion_r2856365081
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/setuptools-pkg_resources.patch b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/setuptools-pkg_resources.patch
> @@ -0,0 +1,24 @@
> [...]
> +--- a/ldap_auth_provider.py
> ++++ b/ldap_auth_provider.py
> +@@ -21,7 +21,7 @@
> + import ldap3
> + import ldap3.core.exceptions
> + import synapse
> +-from pkg_resources import parse_version
> ++from packaging.version import parse as parse_version

Should `packaging` be added to dependencies?
