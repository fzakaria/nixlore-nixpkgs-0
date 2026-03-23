From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandbox-runtime: init at unstable-2026-01-11
Date: Mon, 23 Mar 2026 10:37:14 +0000
Message-ID: <466385.c4109617242@nixpkgs.nixlore.dev>
In-Reply-To: <466385@nixpkgs.nixlore.dev>
References: <466385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466385#issuecomment-4109617242
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not working on this actively right now, on the one hand because [with fence](https://search.nixos.org/packages?channel=unstable&query=fence&show=fence) an independent reimplementation is now available that I much prefer (go instead of typescript, way less dependencies). Also [Upstream was unresponsive to me asking for feedback / a release](https://github.com/anthropic-experimental/sandbox-runtime/issues/56).

Regarding the technology: sandbox runtime is completely focused on Claude code and hard to reuse for other projects, while fence is completely open.

Lastly, [numtide](https://github.com/numtide/llm-agents.nix) has packaged the agent (including the sandbox) already, so a separate sandbox is not really needed.

To be honest I forgot about this pull requests and am thinking that we should perhaps close it?
