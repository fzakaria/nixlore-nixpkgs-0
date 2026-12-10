From: "xtsm" <xtsm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/llama-cpp: Failed to create //.cache for shader cache (Read-only file system)---disabling.
Date: Thu, 10 Dec 2026 21:20:29 +0000
Message-ID: <441531.c7600808249@nixpkgs.nixlore.dev>
In-Reply-To: <441531@nixpkgs.nixlore.dev>
References: <441531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441531#issuecomment-7600808249
X-GitHub-Login: xtsm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this actually a service-breaking issue? I see the same lines in my llama-cpp.service logs, but the service itself works correctly. Surely llama doesn't compile shaders on the inference hot path, why would shader cache be required at all? Could OP's issue with the dying service be somewhere else?
