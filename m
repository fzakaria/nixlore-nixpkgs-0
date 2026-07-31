From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (Part 2) various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Fri, 31 Jul 2026 11:15:46 +0000
Message-ID: <481638.c5142264830@nixpkgs.nixlore.dev>
In-Reply-To: <481638@nixpkgs.nixlore.dev>
References: <481638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481638#issuecomment-5142264830
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably because I was too stupid to use proper shell escaping the first time I looked at the module? preStart and script just makes things easier IMO.
