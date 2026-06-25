From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Thu, 25 Jun 2026 10:25:29 +0000
Message-ID: <534884.c4798235307@nixpkgs.nixlore.dev>
In-Reply-To: <534884@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#issuecomment-4798235307
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 It seems that since version 1.0.64, the universal package has changed to a wrapper that runs the platform-specific native binary (see attached screenshot).

  Looking at the github-copilot-cli releases, copilot-\<platform>-\<arch>.* provides the native binaries, while github-copilot-\<ver>-\<platform>-\<arch>.* provides the Node.js packages.

  In other words, the node_modules that were previously bundled in the universal package in the old derivation are now simply split out per platform.

 - `github-copilot-1.0.64.tgz`
 https://github.com/user-attachments/assets/68239949-e479-4950-9785-7cef1df249f0

- `github-copilot-linux-1.0.64.tgz`
https://github.com/user-attachments/assets/b73556f1-3264-455b-915f-bf31205536f2

- `github-copilot-1.0.63.tgz`
https://github.com/user-attachments/assets/51715215-58d0-4904-abfe-7a451bdff562
