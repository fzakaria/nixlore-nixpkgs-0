From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paseo: 0.15.2 -> 0.15.3
Date: Fri, 06 Nov 2026 22:32:56 +0000
Message-ID: <584182.c6697489096@nixpkgs.nixlore.dev>
In-Reply-To: <584182@nixpkgs.nixlore.dev>
References: <584182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584182#issuecomment-6697489096
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584182`
Commit: `790480c3de7045024eba78544643d6f3c53b4d6c`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- paseo
- paseo-desktop

---
### `aarch64-linux`

  ✅ 2 packages built:

- paseo
- paseo-desktop

---
### `aarch64-darwin`

  ✅ 2 packages built:

- paseo
- paseo-desktop

---

paseo
<pre>cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f2&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f3&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f4&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f5&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f6&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f7&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f8&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f9&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fa&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fb&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fc&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fe&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/ff&#x27;: Disk quota exceeded
cp: preserving permissions for &#x27;/build/cache/_cacache/index-v5&#x27;: Disk quota exceeded
cp: preserving permissions for &#x27;/build/cache/_cacache&#x27;: Disk quota exceeded
cp: cannot create regular file &#x27;/build/cache/package-lock.json&#x27;: Disk quota exceeded
cp: preserving permissions for &#x27;/build/cache&#x27;: Disk quota exceeded
error (ignored): write of 929 bytes: Disk quota exceeded
error (ignored): setting permissions on &quot;/nix/var/nix/builds/nix-2712067-3701952601&quot;: Disk quota exceeded
error (ignored): fchmodat2 &quot;/nix/store/3m8xnlyz4lg891067vbmhfsjwsfrhhdb-paseo-0.15.3.drv.chroot/root/etc&quot;: Disk quota exceeded</pre>

paseo-desktop
<pre>cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f2&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f3&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f4&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f5&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f6&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f7&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f8&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/f9&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fa&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fb&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fc&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/fe&#x27;: Disk quota exceeded
cp: cannot create directory &#x27;/build/cache/_cacache/index-v5/ff&#x27;: Disk quota exceeded
cp: preserving permissions for &#x27;/build/cache/_cacache/index-v5&#x27;: Disk quota exceeded
cp: preserving permissions for &#x27;/build/cache/_cacache&#x27;: Disk quota exceeded
cp: cannot create regular file &#x27;/build/cache/package-lock.json&#x27;: Disk quota exceeded
cp: preserving permissions for &#x27;/build/cache&#x27;: Disk quota exceeded
error (ignored): write of 819 bytes: Disk quota exceeded
error (ignored): setting permissions on &quot;/nix/var/nix/builds/nix-2712100-1957304481&quot;: Disk quota exceeded
error (ignored): fchmodat2 &quot;/nix/store/75iac0519h9niaxy1jgwd73miqwrcybr-paseo-desktop-0.15.3.drv.chroot/root/etc&quot;: Disk quota exceeded</pre>
