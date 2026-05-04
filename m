From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Mon, 04 May 2026 13:24:26 +0000
Message-ID: <426308.c4371409006@nixpkgs.nixlore.dev>
In-Reply-To: <426308@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#issuecomment-4371409006
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rudesome I'm currently updating this to `v4.272.0`.
The patches applied almost cleanly.

Currently I'm struggling with the `deps.json` though.
Following the dotnet documentation I'm building:
`nix-build --attr pkgs.azure-pipelines-agent.fetch-deps`

And execute it afterwards to generate the file.

```console
[...]
Finished dotnetConfigureHook
configurePhase completed in 5 minutes 38 seconds
azure.core 1.40.0 is available at https://api.nuget.org/v3-flatcontainer/azure.core/1.40.0/azure.core.1.40.0.nupkg, but was restored from https://pkgs.dev.azure.com/mseng/PipelineTools/_packaging/nugetvssprivate/nuget/v3/index.json
azure.core 1.50.0 is available at https://api.nuget.org/v3-flatcontainer/azure.core/1.50.0/azure.core.1.50.0.nupkg, but was restored from https://pkgs.dev.azure.com/mseng/PipelineTools/_packaging/nugetvssprivate/nuget/v3/index.json
azure.identity 1.12.0 is available at https://api.nuget.org/v3-flatcontainer/azure.identity/1.12.0/azure.identity.1.12.0.nupkg, but was restored from https://pkgs.dev.azure.com/mseng/PipelineTools/_packaging/nugetvssprivate/nuget/v3/index.json
couldn't find azuredevops-testresultparser 1.0.2
jq: parse error: Unfinished JSON term at EOF at line 17, column 0
```

Could you tell me how you generated it in the first place?
I think the dependency has been in there for seven years now, it's unlikely to have changed in past releases.

**edit** sorry for the accidental close
