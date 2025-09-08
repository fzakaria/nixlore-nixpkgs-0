From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: enable amdgpu-virtio (native context) support
Date: Mon, 08 Sep 2025 20:38:08 +0000
Message-ID: <441300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441300
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As drm native context virtualization is enabled for freedreno via the `freedreno-kmds` meson flag, the [`amdgpu-virtio` flag](https://gitlab.freedesktop.org/mesa/mesa/-/blob/28342d1f11317168f7c0017b0a3c3420c86d8344/meson.options#L244-248) should be enabled as well since Mesa still hasn't enabled it by default but it does work and is generally useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441300
