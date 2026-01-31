From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: rename, move to by-name
Date: Sat, 31 Jan 2026 19:15:23 +0000
Message-ID: <485695.c3829119594@nixpkgs.nixlore.dev>
In-Reply-To: <485695@nixpkgs.nixlore.dev>
References: <485695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485695#issuecomment-3829119594
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485695`
Commit: [`ae2192022faf4471107e7d93ffc70841e2836977`](https://github.com/NixOS/nixpkgs/commit/ae2192022faf4471107e7d93ffc70841e2836977) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae2192022faf4471107e7d93ffc70841e2836977..pull/485695/head))
Merge: [`9b9cb4ed2eb58e9b291f60ee92533980de3a80d5`](https://github.com/NixOS/nixpkgs/commit/9b9cb4ed2eb58e9b291f60ee92533980de3a80d5)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21549394371

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- archisteamfarm

---

Error logs: `x86_64-linux`

archisteamfarm
<pre>
Test Run Successful.
Total tests: 84
     Passed: 82
    Skipped: 2
 Total time: 1.2003 Seconds
Finished dotnetCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing dotnetInstallHook
  ArchiSteamFarm -&gt; /nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/archisteamfarm/
Publishing plugin ArchiSteamFarm.OfficialPlugins.ItemsMatcher
  ArchiSteamFarm.OfficialPlugins.ItemsMatcher -&gt; /nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.ItemsMatcher/
Publishing plugin ArchiSteamFarm.OfficialPlugins.MobileAuthenticator
  ArchiSteamFarm.OfficialPlugins.MobileAuthenticator -&gt; /nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.MobileAuthenticator/
Publishing plugin ArchiSteamFarm.OfficialPlugins.Monitoring
  ArchiSteamFarm.OfficialPlugins.Monitoring -&gt; /nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.Monitoring/
Publishing plugin ArchiSteamFarm.OfficialPlugins.SteamTokenDumper
  ArchiSteamFarm.OfficialPlugins.SteamTokenDumper -&gt; /nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.SteamTokenDumper/
chmod: cannot access &#x27;/nix/store/qf8g0bh02avzkg3srfc8b1y7jb7xwyp1-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/ArchiSteamFarm.dll&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- archisteamfarm

---

Error logs: `aarch64-linux`

archisteamfarm
<pre>
Test Run Successful.
Total tests: 84
     Passed: 82
    Skipped: 2
 Total time: 0.9946 Seconds
Finished dotnetCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing dotnetInstallHook
  ArchiSteamFarm -&gt; /nix/store/54f3fi78ndprgw2jmfg8ng8h0nc8kyjn-archisteamfarm-6.3.1.6/lib/archisteamfarm/
Publishing plugin ArchiSteamFarm.OfficialPlugins.ItemsMatcher
  ArchiSteamFarm.OfficialPlugins.ItemsMatcher -&gt; /nix/store/54f3fi78ndprgw2jmfg8ng8h0nc8kyjn-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.ItemsMatcher/
Publishing plugin ArchiSteamFarm.OfficialPlugins.MobileAuthenticator
  ArchiSteamFarm.OfficialPlugins.MobileAuthenticator -&gt; /nix/store/54f3fi78ndprgw2jmfg8ng8h0nc8kyjn-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.MobileAuthenticator/
Publishing plugin ArchiSteamFarm.OfficialPlugins.Monitoring
  ArchiSteamFarm.OfficialPlugins.Monitoring -&gt; /nix/store/54f3fi78ndprgw2jmfg8ng8h0nc8kyjn-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.Monitoring/
Publishing plugin ArchiSteamFarm.OfficialPlugins.SteamTokenDumper
  ArchiSteamFarm.OfficialPlugins.SteamTokenDumper -&gt; /nix/store/54f3fi78ndprgw2jmfg8ng8h0nc8kyjn-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/plugins/ArchiSteamFarm.OfficialPlugins.SteamTokenDumper/
chmod: cannot access &#x27;/nix/store/54f3fi78ndprgw2jmfg8ng8h0nc8kyjn-archisteamfarm-6.3.1.6/lib/ArchiSteamFarm/ArchiSteamFarm.dll&#x27;: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- archisteamfarm

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- archisteamfarm
