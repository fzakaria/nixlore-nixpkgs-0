From: "Tenshou170" <Tenshou170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/antigravity: init module
Date: Thu, 28 May 2026 15:03:18 +0000
Message-ID: <510915.c4565420114@nixpkgs.nixlore.dev>
In-Reply-To: <510915@nixpkgs.nixlore.dev>
References: <510915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510915#issuecomment-4565420114
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a suggestion and perhaps a question, wouldn't it be better to have all the Antigravity packages (the 2.0 main app/agent orchestrator, IDE and CLI) under one umbrella, given that they're mimicking as a suite? You can declare the options as example `programs.antigravity.enable` for main program, `programs.antigravity.enableIDE` for IDE and `programs.antigravity.enableCLI` for CLI, according to what you think is best.
