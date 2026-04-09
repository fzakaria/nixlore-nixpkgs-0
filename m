From: "ttimasdf" <ttimasdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Failed to start Container Device Interface (CDI) for Nvidia generator
Date: Thu, 09 Apr 2026 14:05:25 +0000
Message-ID: <504939.c4214868486@nixpkgs.nixlore.dev>
In-Reply-To: <504939@nixpkgs.nixlore.dev>
References: <504939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504939#issuecomment-4214868486
X-GitHub-Login: ttimasdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author may be confused on how to switch to new generation then reboot, thinking of it as a chicken-and-egg problem.

The solution is simple: `nh os boot`. activate the new generation on the next boot.

edit: I just booted from a new generation to confirm it works 😃
