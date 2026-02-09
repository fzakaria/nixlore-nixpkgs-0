From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Mon, 09 Feb 2026 14:54:17 +0000
Message-ID: <485978.c3872212587@nixpkgs.nixlore.dev>
In-Reply-To: <485978@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#issuecomment-3872212587
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the daemon seems to start properly, I can see this worrying error in the logs:
```
Failed to survey hardware with engine 'llama.cpp-linux-x86_64-nvidia-cuda-avx2@2.1.0': LMSCore load lib failed - child process with PID 239201 exited with code 1
```
This might suggest that it cannot get to load the relevant cuda libraries.
