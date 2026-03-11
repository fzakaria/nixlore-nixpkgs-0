From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlude: init at 0.7.28.1
Date: Wed, 11 Mar 2026 20:53:03 +0000
Message-ID: <497479.c4042140838@nixpkgs.nixlore.dev>
In-Reply-To: <497479@nixpkgs.nixlore.dev>
References: <497479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497479#issuecomment-4042140838
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497479`
Commit: [`a3e3c9762818970750109db40cbd5cfba31dae3f`](https://github.com/NixOS/nixpkgs/commit/a3e3c9762818970750109db40cbd5cfba31dae3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3e3c9762818970750109db40cbd5cfba31dae3f..pull/497479/head))
Merge: [`5e5bbcb004444c98080e27ab899b8b14a1970a73`](https://github.com/NixOS/nixpkgs/commit/5e5bbcb004444c98080e27ab899b8b14a1970a73)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/22973675968

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- interlude

---
### `aarch64-linux`

  :x: 1 package failed to build:

- interlude

---

Error logs: `aarch64-linux`

interlude
<pre>/nix/store/j5zzlby2b2dzwrkz0vcwcby6b3lqcbkg-dotnet-sdk-9.0.311/share/dotnet/sdk/9.0.311/Sdks/NuGet.Build.Tasks.Pack/build/NuGet.Build.Tasks.Pack.targets(221,5): warning NU5132: &#x27;README.md&#x27; changed from &#x27;01/01/1970&#x27; to &#x27;01/01/1980&#x27; [/build/source/libraries/Percyqaz.Shell/src/Percyqaz.Shell.fsproj]
    1 Warning(s)
    0 Error(s)

Time Elapsed 00:01:02.93
Finished dotnetBuildHook
buildPhase completed in 1 minutes 3 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing dotnetInstallHook
  Interlude -&gt; /nix/store/j5lp5980dq01s7lmsajpik1kp6cvbhdh-interlude-0.7.28.1/lib/interlude/
Copying &#x27;/nix/store/cgaldmpp6h1qcalwm7fzj2lrq0r4jpkl-Interlude.desktop/share/applications/Interlude.desktop&#x27; into &#x27;/nix/store/j5lp5980dq01s7lmsajpik1kp6cvbhdh-interlude-0.7.28.1/share/applications&#x27;
Finished dotnetInstallHook
Running phase: dotnetFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dotnetFixupPhase&quot; }
installed wrapper to /nix/store/j5lp5980dq01s7lmsajpik1kp6cvbhdh-interlude-0.7.28.1/bin/Interlude
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
rm: missing operand
Try &#x27;rm --help&#x27; for more information.</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
