From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versionCheckHook: Check for --version first
Date: Thu, 20 Nov 2025 13:02:42 +0000
Message-ID: <463218.c3557948031@nixpkgs.nixlore.dev>
In-Reply-To: <463218@nixpkgs.nixlore.dev>
References: <463218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463218#issuecomment-3557948031
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar The last `sed` removes double empty lines from the files as was the case when `versionCheckProgramArg` was floating by itself - you can look at `ahoy` for example in the diff.

The pattern I just took from your command.
