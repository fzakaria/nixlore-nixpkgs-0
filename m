From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchMixDeps, mixRelease: move env variables into env
Date: Thu, 12 Feb 2026 19:14:20 +0000
Message-ID: <489754.c3892900226@nixpkgs.nixlore.dev>
In-Reply-To: <489754@nixpkgs.nixlore.dev>
References: <489754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489754#issuecomment-3892900226
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489754`
Commit: `dcac6214503e0bdfac2d77b88a7ec180e25edc5f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pinchflat
- plausible

---

Error logs: `x86_64-linux`

pinchflat
<pre> 42 │     Module.eval_quoted(__MODULE__, quoted, [], __ENV__)
    │            ~
    │
    └─ lib/timezone/utils.ex:42:12: Timex.Timezone.Utils (module)

Generated timex app
==&gt; cc_precompiler
Compiling 3 files (.ex)
Generated cc_precompiler app
==&gt; exqlite
could not compile dependency :exqlite, &quot;mix compile&quot; failed. Errors may have been logged above. You can recompile this dependency with &quot;mix deps.compile exqlite --force&quot;, update it with &quot;mix deps.update exqlite&quot; or clean it with &quot;mix deps.clean exqlite&quot;
** (File.Error) could not make directory (with -p) &quot;/homeless-shelter/.cache/elixir_make&quot;: no such file or directory
    (elixir 1.18.4) lib/file.ex:346: File.mkdir_p!/1
    (elixir_make 0.9.0) lib/elixir_make/artefact.ex:22: ElixirMake.Artefact.cache_dir/0
    (elixir_make 0.9.0) lib/elixir_make/artefact.ex:85: ElixirMake.Artefact.archive_path/3
    (elixir_make 0.9.0) lib/mix/tasks/compile.elixir_make.ex:226: Mix.Tasks.Compile.ElixirMake.download_or_reuse_nif/3
    (elixir_make 0.9.0) lib/mix/tasks/compile.elixir_make.ex:169: Mix.Tasks.Compile.ElixirMake.run/1
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (mix 1.18.4) lib/mix/tasks/compile.all.ex:117: Mix.Tasks.Compile.All.run_compiler/2
    (mix 1.18.4) lib/mix/tasks/compile.all.ex:97: Mix.Tasks.Compile.All.compile/4</pre>

plausible
<pre>Compiling 14 files (.ex)
Generated finch app
==&gt; req
Compiling 17 files (.ex)
Generated req app
==&gt; ch
Compiling 8 files (.ex)
Generated ch app
==&gt; rustler_precompiled
Compiling 4 files (.ex)
Generated rustler_precompiled app
==&gt; mjml
Compiling 3 files (.ex)

== Compilation error in file lib/mjml/native.ex ==
** (MatchError) no match of right hand side value: {:error, :enoent}
    (rustler_precompiled 0.7.3) lib/rustler_precompiled.ex:1014: RustlerPrecompiled.write_metadata/2
    (rustler_precompiled 0.7.3) lib/rustler_precompiled.ex:209: RustlerPrecompiled.__using__/2
    lib/mjml/native.ex:23: (module)
could not compile dependency :mjml, &quot;mix compile&quot; failed. Errors may have been logged above. You can recompile this dependency with &quot;mix deps.compile mjml --force&quot;, update it with &quot;mix deps.update mjml&quot; or clean it with &quot;mix deps.clean mjml&quot;</pre>
