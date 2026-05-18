From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vite-plus: init at 0.1.18
Date: Mon, 18 May 2026 23:26:40 +0000
Message-ID: <500492.rc3262758860@nixpkgs.nixlore.dev>
In-Reply-To: <500492.patch.1af3f381ec54@nixpkgs.nixlore.dev>
References: <500492@nixpkgs.nixlore.dev> <500492.patch.1af3f381ec54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500492#discussion_r3262758860
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vite-plus/deduplicate-brush-parser.patch b/pkgs/by-name/vi/vite-plus/deduplicate-brush-parser.patch

```suggestion
 dependencies = [
- "brush-parser 0.3.0 (git+https://github.com/reubeno/brush?rev=dcb760933b10ee0433d7b740a5709b06f5c67c6b)",
+ "brush-parser 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
  "diff-struct",
```
