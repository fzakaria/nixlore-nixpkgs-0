From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.6.6 -> 3.7.1
Date: Mon, 13 Jul 2026 21:27:23 +0000
Message-ID: <541570.c4962846017@nixpkgs.nixlore.dev>
In-Reply-To: <541570@nixpkgs.nixlore.dev>
References: <541570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541570#issuecomment-4962846017
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits fixing the CVEs are in order:

- CVE-2026-0719: https://gitlab.gnome.org/GNOME/libsoup/-/commit/1972635264f1d9ab1823c8b6becf921b4125b513
- CVE-2026-0716: https://gitlab.gnome.org/GNOME/libsoup/-/commit/6ff7ef0fd5fa4360bf99ec8322d95dd89a874770 ([already in 3.6.6](https://gitlab.gnome.org/GNOME/libsoup/-/commit/4aaaa9a2a9d85638411083bd3587b15146cadf4b))
- CVE-2026-12478 (follow-up for CVE-2026-0716): https://gitlab.gnome.org/GNOME/libsoup/-/commit/303256edac53bd9321fb6ec61924ea82f04ed284
- CVE-2026-6324: https://gitlab.gnome.org/GNOME/libsoup/-/commit/96ac392b444d01bd5de1d1276b187c3ed49d048c + regression fix in https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/538
- CVE-2026-5119: https://gitlab.gnome.org/GNOME/libsoup/-/commit/b0626fff8538e3dd4a52f148d91c8348d51d64d1
- CVE-2026-4271: https://gitlab.gnome.org/GNOME/libsoup/-/commit/489affa74c8a229b8a4dd541710d4a5debedb7b4
- CVE-2026-1536: https://gitlab.gnome.org/GNOME/libsoup/-/commit/5c1a2e9c06a834eb715f60265a877f5b882cc1b1 ([already in 3.6.6](https://gitlab.gnome.org/GNOME/libsoup/-/commit/7609c3095f815ea93bdbaeaa76b433ab7d1fb922))
- CVE-2026-2708: https://gitlab.gnome.org/GNOME/libsoup/-/commit/e032d3e9b0a27d10597398023532dd8f9b6654cf
- CVE-2026-2369: https://gitlab.gnome.org/GNOME/libsoup/-/commit/b91bbd7d7888c85b17a8b33173caa806dff51681 ([already in 3.6.6](https://gitlab.gnome.org/GNOME/libsoup/-/commit/af4bde990270b825b7d110a495cc65de9e2ec32f))
