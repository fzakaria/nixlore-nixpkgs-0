From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_2_4: mark vulnerable
Date: Fri, 25 Jul 2025 22:59:58 +0000
Message-ID: <427813.c3120619419@nixpkgs.nixlore.dev>
In-Reply-To: <427813@nixpkgs.nixlore.dev>
References: <427813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427813#issuecomment-3120619419
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `chatty`: insecure due to olm vuln (depends on libcmatrix, which then depends on libolm3).
  - https://gitlab.gnome.org/World/Chatty/-/issues/932
  - https://source.puri.sm/Librem5/libcmatrix/-/issues/46
- `gnome-recipes`: insecure due to libsoup 2.4 (https://gitlab.gnome.org/GNOME/recipes/-/merge_requests/47)
- `libgdata`: insecure due to libsoup 2.4 (https://gitlab.gnome.org/GNOME/libgdata/-/merge_requests/49)
