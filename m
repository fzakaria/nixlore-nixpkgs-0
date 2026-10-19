From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yyjson: 0.12.0 -> 0.13.0
Date: Mon, 19 Oct 2026 18:38:37 +0000
Message-ID: <575971.c6274518980@nixpkgs.nixlore.dev>
In-Reply-To: <575971@nixpkgs.nixlore.dev>
References: <575971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575971#issuecomment-6274518980
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575971 --additional-package yyjson.tests`
Commit: `b0308793f1144e45d97af0e501ec2eb859c2f8fc`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- zrythm

  ✅ 1 test built:

- yyjson.tests.pkg-config

  ✅ 14 packages built:

- libsecretspec-resolver
- inspircd
- siril
- wayfire
- nugget-doom
- woof-doom
- yyjson
- wayfirePlugins.wayfire-plugins-extra
- fastfetch-unwrapped
- fastfetch
- fetch
- durdraw
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell

---

zrythm
<pre>- /nix/store/9s2g6cbca4k1spi0qsp3w2plpdggb64s-pango-1.57.1-bin/share
- /nix/store/mq0z878vjvid7xic1v6cchwbb0zqqj0f-gsettings-desktop-schemas-50.1/share
- /nix/store/98zpq1mj2hrmh6ymd044i7y9whzxll5a-gtk4-4.22.4/share
- /nix/store/axacrrcp4bwpmy1brqm7i4pdj68fjsak-librsvg-2.62.3-dev/share
- /nix/store/8cqgh75f63kcsgskg9fswm4n15h97d1g-librsvg-2.62.3/share
- /nix/store/dl38pix4jvabi5smb9wywhp6pimmpva6-patchelf-0.19.2/share

Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Wrapping program &#x27;/nix/store/3jp2a39c3l6wr3chq0ydxwgaxw4fabvh-zrythm-1.0.0/bin/zrythm_launch&#x27;
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:68:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>
