From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: system-wide policies option
Date: Tue, 03 Mar 2026 13:13:16 +0000
Message-ID: <496195.c3991001199@nixpkgs.nixlore.dev>
In-Reply-To: <496195@nixpkgs.nixlore.dev>
References: <496195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496195#issuecomment-3991001199
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of vscode when you open the vscode settings and search for "@hasPolicy"? Without binding the policy file to vscode, no settings can be found that have a policy (at least on my system). But if I bind the file, vscode detects the configs and correctly shows, that they are configured by an enterprise policy.
