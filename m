From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.hcl: 0.105.1 -> 0.106.0
Date: Tue, 29 Jul 2025 14:37:04 +0000
Message-ID: <428914.r3067903097@nixpkgs.nixlore.dev>
In-Reply-To: <428914@nixpkgs.nixlore.dev>
References: <428914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428914#pullrequestreview-3067903097
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this needs to wait on #427953
```
Error:   × Failed to send plugin call to `hcl`
  help: try loading the plugin again with `plugin use 'hcl'`

Error: nu::shell::plugin_failed_to_load

  × Plugin failed to load: Plugin `hcl` is compiled for nushell version
  │ 0.106.0, which is not compatible with version 0.105.1
```
