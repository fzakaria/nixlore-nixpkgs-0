From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Prefer `socat` over `telnet` for interactive PDB sessions in NixOS tests
Date: Tue, 06 Oct 2026 16:40:56 +0000
Message-ID: <566839.r5431701022@nixpkgs.nixlore.dev>
In-Reply-To: <566839@nixpkgs.nixlore.dev>
References: <566839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566839#pullrequestreview-5431701022
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like that, thanks 👍 

One small thing before we merge, would you mind writing out the `socat`-command before we start `RemotePdb` in the test-driver? I guess some people might be used to the telnet-thing now and adding this right above the output from remote-pdb will increase the visibility of this change.
