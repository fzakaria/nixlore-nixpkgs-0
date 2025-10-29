From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Wed, 29 Oct 2025 12:54:54 +0000
Message-ID: <456226.c3461378516@nixpkgs.nixlore.dev>
In-Reply-To: <456226@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#issuecomment-3461378516
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I force pushed twice with only variable renaming changes, but got +0.8450% and -1.0678% CPU time changes before and after force-push, both claim to be p < 0.01.

I don't think the CI report's CPU time change is significant or the p-value trustworthy.
