From: "DeimElias" <DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbz: init at 1.2.2
Date: Mon, 23 Mar 2026 05:37:09 +0000
Message-ID: <498106.c4108134764@nixpkgs.nixlore.dev>
In-Reply-To: <498106@nixpkgs.nixlore.dev>
References: <498106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498106#issuecomment-4108134764
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great. I also tried to package this, but it wasn't successful. So I'm glad someone made it this far. I tried your package, and just want to share that it crashes when you try to load your local music. Here is the log:

```
(qbz:1660479): GLib-GIO-ERROR **: 23:31:24.248: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[repl_entry #15:1:1]
 1 │ nix run "github:NixOS/nixpkgs/pull/498106/head#qbz"
   · ─┬─
   ·  ╰── core dumped with SIGTRAP (5)
   ╰────
```
