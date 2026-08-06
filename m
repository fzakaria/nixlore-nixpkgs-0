From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: fix tests
Date: Thu, 06 Aug 2026 17:43:45 +0000
Message-ID: <548744.c5207920619@nixpkgs.nixlore.dev>
In-Reply-To: <548744@nixpkgs.nixlore.dev>
References: <548744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548744#issuecomment-5207920619
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548744 --package roslyn-ls.tests`
Commit: `ce3c80d3dd09633eaf32d1420c154741fcf59d6f`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- roslyn-ls.tests.no-sdk
- roslyn-ls.tests.with-net10-sdk
- roslyn-ls.tests.with-net8-sdk
- roslyn-ls.tests.with-net9-sdk

  :white_check_mark: 1 package built:

- roslyn-ls.tests.version

---

Error logs: `x86_64-linux`

roslyn-ls.tests.no-sdk
<pre>

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Razor.Compiler.dll added to workspace.&quot;}}Content-Length: 277

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.CSharp.dll added to workspace.&quot;}}Content-Length: 299

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Workspaces.MSBuild.Contracts.dll added to workspace.&quot;}}Content-Length: 280

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Scripting.dll added to workspace.&quot;}}Content-Length: 296

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.ExternalAccess.Extensions.dll added to workspace.&quot;}}timeout!</pre>

roslyn-ls.tests.with-net10-sdk
<pre>

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.ExternalAccess.Extensions.dll added to workspace.&quot;}}Content-Length: 280

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Scripting.dll added to workspace.&quot;}}Content-Length: 277

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.CSharp.dll added to workspace.&quot;}}Content-Length: 276

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Elfie.dll added to workspace.&quot;}}Content-Length: 293

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.ExternalAccess.Copilot.dll added to workspace.&quot;}}timeout!</pre>

roslyn-ls.tests.with-net8-sdk
<pre>

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.ExternalAccess.Extensions.dll added to workspace.&quot;}}Content-Length: 299

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Workspaces.MSBuild.Contracts.dll added to workspace.&quot;}}Content-Length: 277

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.CSharp.dll added to workspace.&quot;}}Content-Length: 286

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.CSharp.Features.dll added to workspace.&quot;}}Content-Length: 276

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Elfie.dll added to workspace.&quot;}}timeout!</pre>

roslyn-ls.tests.with-net9-sdk
<pre>

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.CSharp.dll added to workspace.&quot;}}Content-Length: 285

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Razor.Compiler.dll added to workspace.&quot;}}Content-Length: 286

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.CSharp.Features.dll added to workspace.&quot;}}Content-Length: 288

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Remote.ServiceHub.dll added to workspace.&quot;}}Content-Length: 283

{&quot;jsonrpc&quot;:&quot;2.0&quot;,&quot;method&quot;:&quot;window/logMessage&quot;,&quot;params&quot;:{&quot;type&quot;:5,&quot;message&quot;:&quot;[LanguageServerWorkspaceFactory] Solution-level analyzer at /nix/store/kclwy0nd7fyv39ihp36mkcrd38d4y36r-roslyn-ls-5.11.0-1.26379.2/lib/roslyn-ls/Microsoft.CodeAnalysis.Remote.Razor.dll added to workspace.&quot;}}timeout!</pre>
