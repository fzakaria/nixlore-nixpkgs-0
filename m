From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 140.0.7339.207 -> 141.0.7390.54
Date: Fri, 03 Oct 2025 11:48:23 +0000
Message-ID: <448206.c3365389072@nixpkgs.nixlore.dev>
In-Reply-To: <448206@nixpkgs.nixlore.dev>
References: <448206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448206#issuecomment-3365389072
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448206`
Commit: [`0ef3364d4d90cfd28d399cba2c9c6249e80e35eb`](https://github.com/NixOS/nixpkgs/commit/0ef3364d4d90cfd28d399cba2c9c6249e80e35eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ef3364d4d90cfd28d399cba2c9c6249e80e35eb..pull/448206/head))
Merge: [`ec2c1528cfb30ba07ad7f4605b1101b1a5c31a94`](https://github.com/NixOS/nixpkgs/commit/ec2c1528cfb30ba07ad7f4605b1101b1a5c31a94)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/18221225428

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- google-chrome
- netflix

---

Error logs: `x86_64-linux`

google-chrome
<pre>&#x27;opt/google/chrome/xdg-mime&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/google/chrome/xdg-mime&#x27;
&#x27;opt/google/chrome/xdg-settings&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/google/chrome/xdg-settings&#x27;
&#x27;usr/share/appdata&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/appdata&#x27;
&#x27;usr/share/appdata/google-chrome.appdata.xml&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/appdata/google-chrome.appdata.xml&#x27;
&#x27;usr/share/applications&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/applications&#x27;
&#x27;usr/share/applications/com.google.Chrome.desktop&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/applications/com.google.Chrome.desktop&#x27;
&#x27;usr/share/applications/google-chrome.desktop&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/applications/google-chrome.desktop&#x27;
&#x27;usr/share/doc&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/doc&#x27;
&#x27;usr/share/doc/google-chrome-stable&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/doc/google-chrome-stable&#x27;
&#x27;usr/share/doc/google-chrome-stable/changelog.gz&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/doc/google-chrome-stable/changelog.gz&#x27;
&#x27;usr/share/gnome-control-center&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/gnome-control-center&#x27;
&#x27;usr/share/gnome-control-center/default-apps&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/gnome-control-center/default-apps&#x27;
&#x27;usr/share/gnome-control-center/default-apps/google-chrome.xml&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/gnome-control-center/default-apps/google-chrome.xml&#x27;
&#x27;usr/share/man&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/man&#x27;
&#x27;usr/share/man/man1&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/man/man1&#x27;
&#x27;usr/share/man/man1/google-chrome-stable.1.gz&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/man/man1/google-chrome-stable.1.gz&#x27;
&#x27;usr/share/man/man1/google-chrome.1.gz&#x27; -&gt; &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/man/man1/google-chrome.1.gz&#x27;
removed &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/google/chrome/libvulkan.so.1&#x27;
&#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/google/chrome/libvulkan.so.1&#x27; -&gt; &#x27;/nix/store/wzngf2vhv7bhy3zqmq1716lgr7p1cwiq-vulkan-loader-1.4.321.0/lib/libvulkan.so.1&#x27;
substitute(): ERROR: file &#x27;/nix/store/y73g4vc3gbqlmgckxivvijkgibb8c5yy-google-chrome-141.0.7390.54/share/menu/google-chrome.menu&#x27; does not exist</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
