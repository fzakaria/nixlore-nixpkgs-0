From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Thu, 11 Jun 2026 14:00:19 +0000
Message-ID: <426308.c4681363918@nixpkgs.nixlore.dev>
In-Reply-To: <426308@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#issuecomment-4681363918
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rudesome I did 15 runs on arm64, seven failed:

six times `Microsoft.VisualStudio.Services.Agent.Tests.Listener.AgentL0.TestRunAsync`
and once `Microsoft.VisualStudio.Services.Agent.Tests.NodeHandlerL0AllSpecs.NodeHandler_AllScenarios_on_legacy`

Both work eventually, but appear to be unstable.
