From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filestash: init at 0-unstable-2025-12-05
Date: Sun, 07 Dec 2025 06:33:32 +0000
Message-ID: <468176.c3621700963@nixpkgs.nixlore.dev>
In-Reply-To: <468176@nixpkgs.nixlore.dev>
References: <468176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468176#issuecomment-3621700963
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468176`
Commit: `898eb62a0612a22f490bddf1ff0da79932257034`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- filestash

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

filestash
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/b569kwr5fblrscl3cy7v7ndiz60hyhq9-pwd.patch
patching file server/common/files.go
patchPhase completed in 31 seconds
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
sh -c go run ../generator/mime.go &gt; mime_generated.go &amp;&amp; go fmt mime_generated.go
mime_generated.go
go run ../generator/emacs-el.go
Building subPackage .
Building subPackage ./cmd
# github.com/mickael-kerjean/filestash/server/plugin/plg_image_c
image_gif.c:134:41: error: call to undeclared function &#x27;reallocarray&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
image_gif.c:134:24: warning: cast to &#x27;unsigned char *&#x27; from smaller integer type &#x27;int&#x27; [-Wint-to-pointer-cast]</pre>
