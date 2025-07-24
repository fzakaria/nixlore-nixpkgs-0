From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: force local installation
Date: Thu, 24 Jul 2025 13:15:45 +0000
Message-ID: <427805.r3051640855@nixpkgs.nixlore.dev>
In-Reply-To: <427805@nixpkgs.nixlore.dev>
References: <427805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427805#pullrequestreview-3051640855
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok, my mistake, ran the review result from a shell with a conflicting elixir+hex. Here's from an empty one:

```
Content-Length: 103

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Started ElixirLS v0.28.1","type":3}}Content-Length: 102

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Running in /private/tmp","type":3}}Content-Length: 130

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"ElixirLS built with elixir \"1.18.4\" on OTP \"27\"","type":3}}Content-Length: 151

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Running on elixir \"1.18.4 (compiled with Erlang/OTP 27)\" on OTP \"27\"","type":3}}Content-Length: 109

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Protocols are not consolidated","type":3}}Content-Length: 319

{"jsonrpc":"2.0","method":"telemetry/event","params":{"name":"eep48","properties":{"elixir_ls.eep48":"true","elixir_ls.elixir_release":"1.18","elixir_ls.elixir_version":"1.18.4","elixir_ls.erts_version":"15.2.7.1","elixir_ls.mix_env":"dev","elixir_ls.mix_target":"host","elixir_ls.otp_release":"27"},"measurements":{}}}Content-Length: 164

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Elixir sources not found (checking in /). Code navigation to Elixir modules disabled.","type":3}}Content-Length: 338

{"jsonrpc":"2.0","method":"telemetry/event","params":{"name":"elixir_sources","properties":{"elixir_ls.elixir_release":"1.18","elixir_ls.elixir_sources":"false","elixir_ls.elixir_version":"1.18.4","elixir_ls.erts_version":"15.2.7.1","elixir_ls.mix_env":"dev","elixir_ls.mix_target":"host","elixir_ls.otp_release":"27"},"measurements":{}}}Content-Length: 331

{"jsonrpc":"2.0","method":"telemetry/event","params":{"name":"otp_sources","properties":{"elixir_ls.elixir_release":"1.18","elixir_ls.elixir_version":"1.18.4","elixir_ls.erts_version":"15.2.7.1","elixir_ls.mix_env":"dev","elixir_ls.mix_target":"host","elixir_ls.otp_release":"27","elixir_ls.otp_sources":"true"},"measurements":{}}}
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
